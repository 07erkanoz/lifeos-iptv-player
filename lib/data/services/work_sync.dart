/// Device-to-device sync of AI work knowledge (`work_enrichment`).
///
/// Devices never overwrite each other blindly. For each work both sides
/// pick the same winner with a total order, then fill the winner's empty
/// fields from the other copy, so every device converges on the same row
/// whichever side syncs first:
///
/// 1. a user's hand edit beats an AI answer (between two edits, the
///    newer one wins);
/// 2. an identified work beats an "unknown" marker (confidence 0);
/// 3. a newer knowledge schema beats an older one;
/// 4. higher confidence, then newer `updatedAt`, then device id.
///
/// `updatedAt` travels unchanged — a merge is not a new answer — and a
/// merge that changes nothing writes nothing, so two devices never
/// ping-pong a row back and forth.
library;

import 'dart:convert';

import 'package:drift/drift.dart' show Value;

import 'package:lifeostv/data/datasources/local/database.dart';

/// Rows per sync round trip (≈0.5 KB each, well under the 16 MB cap).
const int workSyncPageSize = 3000;

/// Wire form of one row. `updatedAt` in ms since epoch.
Map<String, dynamic> workToWire(WorkEnrichmentData w) => {
  'workKey': w.workKey,
  'type': w.type,
  'title': w.title,
  'originalTitle': w.originalTitle,
  'year': w.year,
  'genreIds': w.genreIds,
  'moods': w.moods,
  'themes': w.themes,
  'keywords': w.keywords,
  'director': w.director,
  'castNames': w.castNames,
  'franchise': w.franchise,
  'franchiseOrder': w.franchiseOrder,
  'warnViolence': w.warnViolence,
  'warnSex': w.warnSex,
  'warnLanguage': w.warnLanguage,
  'warnFear': w.warnFear,
  'ageRating': w.ageRating,
  'summary': w.summary,
  'summaryLang': w.summaryLang,
  'confidence': w.confidence,
  'source': w.source,
  'userEdited': w.userEdited,
  'model': w.model,
  'schemaVersion': w.schemaVersion,
  'deviceId': w.deviceId,
  'updatedAt': w.updatedAt.millisecondsSinceEpoch,
};

/// Parses a received row; null when it isn't a valid work.
WorkEnrichmentData? workFromWire(Object? raw) {
  if (raw is! Map) return null;
  String? s(String k, [int max = 2000]) {
    final v = raw[k];
    if (v is! String) return null;
    final t = v.trim();
    if (t.isEmpty) return null;
    return t.length <= max ? t : t.substring(0, max);
  }

  int? i(String k) {
    final v = raw[k];
    return v is num && v.isFinite ? v.toInt() : null;
  }

  int? level(String k) {
    final v = i(k);
    return v == null ? null : v.clamp(0, 3);
  }

  final key = s('workKey', 300);
  final type = s('type', 10);
  if (key == null || (type != 'movie' && type != 'series')) return null;
  final parts = key.split('|');
  if (parts.length != 3 || parts[0] != type || parts[1].isEmpty) return null;
  final conf = raw['confidence'];
  final updated = i('updatedAt');
  final now = DateTime.now();
  return WorkEnrichmentData(
    workKey: key,
    type: type!,
    title: s('title', 300) ?? parts[1],
    originalTitle: s('originalTitle', 300),
    year: i('year'),
    genreIds: s('genreIds', 200),
    moods: s('moods', 300),
    themes: s('themes', 500),
    keywords: s('keywords', 500),
    director: s('director', 200),
    castNames: s('castNames', 500),
    franchise: s('franchise', 200),
    franchiseOrder: i('franchiseOrder'),
    warnViolence: level('warnViolence'),
    warnSex: level('warnSex'),
    warnLanguage: level('warnLanguage'),
    warnFear: level('warnFear'),
    ageRating: s('ageRating', 10),
    summary: s('summary', 1000),
    summaryLang: s('summaryLang', 10),
    confidence: conf is num && conf.isFinite
        ? conf.toDouble().clamp(0.0, 1.0)
        : null,
    source: s('source', 20) ?? 'ai',
    userEdited: raw['userEdited'] == true,
    model: s('model', 100),
    schemaVersion: i('schemaVersion') ?? 1,
    deviceId: s('deviceId', 100),
    // A clock in the future must not win every later merge.
    updatedAt: updated == null
        ? DateTime.fromMillisecondsSinceEpoch(0)
        : DateTime.fromMillisecondsSinceEpoch(
            updated.clamp(0, now.millisecondsSinceEpoch),
          ),
    changedAt: 0,
  );
}

bool _identified(WorkEnrichmentData w) => (w.confidence ?? 0) > 0;

/// > 0 when [a] wins over [b]. Total and symmetric: compare(a,b) ==
/// -compare(b,a), so both devices pick the same winner.
int compareWork(WorkEnrichmentData a, WorkEnrichmentData b) {
  int byBool(bool x, bool y) => x == y ? 0 : (x ? 1 : -1);
  var c = byBool(a.userEdited, b.userEdited);
  if (c != 0) return c;
  if (a.userEdited) {
    c = _seconds(a).compareTo(_seconds(b));
    if (c != 0) return c;
  }
  c = byBool(_identified(a), _identified(b));
  if (c != 0) return c;
  c = a.schemaVersion.compareTo(b.schemaVersion);
  if (c != 0) return c;
  c = (a.confidence ?? 0).compareTo(b.confidence ?? 0);
  if (c != 0) return c;
  c = _seconds(a).compareTo(_seconds(b));
  if (c != 0) return c;
  c = (a.deviceId ?? '').compareTo(b.deviceId ?? '');
  if (c != 0) return c;
  // Last resort so the order is total even for equal metadata.
  return jsonEncode(_content(a)).compareTo(jsonEncode(_content(b)));
}

// Drift stores DateTime in whole seconds; compare at that precision so a
// row read back from disk ties with the one that was sent.
int _seconds(WorkEnrichmentData w) =>
    w.updatedAt.millisecondsSinceEpoch ~/ 1000;

/// The merged row of [local] and [remote], or null when [local] already
/// equals it (nothing to write).
WorkEnrichmentData? mergeWork(
  WorkEnrichmentData? local,
  WorkEnrichmentData remote,
) {
  if (local == null) return remote;
  final c = compareWork(local, remote);
  // On a full tie the local row stays the base; filling then makes both
  // sides equal.
  final win = c >= 0 ? local : remote;
  final lose = c >= 0 ? remote : local;
  // A hand edit is authoritative as a whole; an AI answer borrows fields
  // it lacks from another identified answer of the same work.
  final fill = !win.userEdited && _identified(lose);
  T? f<T>(T? w, T? l) => w ?? (fill ? l : null);
  final merged = win.copyWith(
    originalTitle: Value(f(win.originalTitle, lose.originalTitle)),
    year: Value(f(win.year, lose.year)),
    genreIds: Value(f(win.genreIds, lose.genreIds)),
    moods: Value(f(win.moods, lose.moods)),
    themes: Value(f(win.themes, lose.themes)),
    keywords: Value(f(win.keywords, lose.keywords)),
    director: Value(f(win.director, lose.director)),
    castNames: Value(f(win.castNames, lose.castNames)),
    franchise: Value(f(win.franchise, lose.franchise)),
    franchiseOrder: Value(f(win.franchiseOrder, lose.franchiseOrder)),
    warnViolence: Value(f(win.warnViolence, lose.warnViolence)),
    warnSex: Value(f(win.warnSex, lose.warnSex)),
    warnLanguage: Value(f(win.warnLanguage, lose.warnLanguage)),
    warnFear: Value(f(win.warnFear, lose.warnFear)),
    ageRating: Value(f(win.ageRating, lose.ageRating)),
    summary: Value(win.summary ?? (fill ? lose.summary : null)),
    summaryLang: Value(
      win.summary != null ? win.summaryLang : (fill ? lose.summaryLang : null),
    ),
    changedAt: local.changedAt,
  );
  return _sameContent(merged, local) ? null : merged;
}

Map<String, dynamic> _content(WorkEnrichmentData w) =>
    workToWire(w)..['updatedAt'] = _seconds(w);

bool _sameContent(WorkEnrichmentData a, WorkEnrichmentData b) {
  final x = _content(a), y = _content(b);
  for (final k in x.keys) {
    if (x[k] != y[k]) return false;
  }
  return true;
}

/// Sync cursor "changedAtMs|workKey" — rows strictly after it are new.
({int at, String key})? parseWorkCursor(Object? raw) {
  if (raw is! String) return null;
  final i = raw.indexOf('|');
  if (i <= 0) return null;
  final at = int.tryParse(raw.substring(0, i));
  return at == null ? null : (at: at, key: raw.substring(i + 1));
}

String workCursorOf(WorkEnrichmentData w) => '${w.changedAt}|${w.workKey}';
