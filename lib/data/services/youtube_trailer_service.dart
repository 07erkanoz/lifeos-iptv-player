import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:lifeostv/utils/trailer_matching.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

/// Resolves a YouTube watch URL or bare video id into a direct stream URL
/// that media_kit / mpv can open directly — no WebView, no YouTube
/// branding, plays through the same pipeline as our IPTV streams.
///
/// Used by hero billboard / hover preview to autoplay muted trailers
/// without launching an external browser.
class YouTubeTrailerService {
  YouTubeTrailerService._();
  static final YouTubeTrailerService instance = YouTubeTrailerService._();

  final YoutubeExplode _yt = YoutubeExplode();

  // 1h cache. The signed URLs YouTube returns are valid for ~6h, so an
  // hour is well within their lifetime and prevents re-extraction
  // thrash when the user keeps coming back to the same hero item.
  static const Duration _ttl = Duration(hours: 1);
  final Map<String, _CachedUrl> _cache = {};

  // Search query → resolved video id, cached for the session. Search is
  // expensive (full HTML page from YouTube + parse) and the result for
  // a given title doesn't change minute to minute. Negative results
  // also cached so missing trailers don't get retried every slide.
  static const Duration _searchTtl = Duration(hours: 6);
  final Map<String, _CachedSearch> _searchCache = {};

  // Global single-flight gate. Even when many widgets schedule
  // extractions in parallel (rapid hover across cards, hero auto-
  // rotate firing while detail page is opening, etc.) we run only
  // ONE network round-trip at a time. Cuts CPU + bandwidth spikes
  // and keeps libmpv from queuing up several concurrent decode
  // pipelines on weaker devices. Cached lookups skip the gate.
  Future<void>? _inflight;

  /// Returns a direct stream URL for [videoIdOrUrl], or null if the
  /// video can't be extracted (region lock, embed disabled, deleted,
  /// network error). Negative results are also cached so we don't
  /// hammer YouTube for known-bad ids.
  ///
  /// Prefers muxed audio+video at ≤720p — preview quality is plenty
  /// for a hero billboard and keeps bandwidth low.
  Future<String?> extractStreamUrl(
    String videoIdOrUrl, {
    bool requireAudio = false,
  }) async {
    if (_extractionUnavailable) return null;
    final id = _normalizeId(videoIdOrUrl);
    if (id == null) return null;
    final cacheKey = requireAudio ? '$id:audio' : id;

    final cached = _cache[cacheKey];
    if (cached != null && DateTime.now().difference(cached.fetchedAt) < _ttl) {
      return cached.url;
    }

    // Serialize through the single-flight gate so we never spawn two
    // YouTube round-trips at once.
    return _serialize(
      () => _extractStreamUrlImpl(id, requireAudio: requireAudio),
    );
  }

  Future<String?> _extractStreamUrlImpl(
    String id, {
    bool requireAudio = false,
  }) async {
    final cacheKey = requireAudio ? '$id:audio' : id;
    // Re-check cache inside the gate — another waiter might have
    // populated it while we were queued.
    final cachedAgain = _cache[cacheKey];
    if (cachedAgain != null &&
        DateTime.now().difference(cachedAgain.fetchedAt) < _ttl) {
      return cachedAgain.url;
    }

    try {
      final manifest = await _yt.videos.streamsClient.getManifest(id);

      // Muxed = audio+video in one stream → ideal for media_kit, no
      // demux gymnastics. Newer videos may not have muxed at all
      // (YouTube only ships muxed up to 360p these days), so we fall
      // back to video-only after.
      String? url;

      final muxedSorted = manifest.muxed.sortByVideoQuality();
      if (muxedSorted.isNotEmpty) {
        // Pick the highest muxed (typically 360p) — preview is small,
        // doesn't need 4k.
        url = muxedSorted.first.url.toString();
      } else if (!requireAudio) {
        // Video-only at the lowest quality that's still presentable
        // (~480p). Audio doesn't matter — the preview is muted.
        final videoOnly = manifest.videoOnly.sortByVideoQuality();
        if (videoOnly.isNotEmpty) {
          // Lowest first since we sorted descending — pick last for low.
          url = videoOnly.last.url.toString();
        }
      }

      url ??= await _desktopWatchUrl(id);
      _cache[cacheKey] = _CachedUrl(url: url, fetchedAt: DateTime.now());
      return url;
    } catch (_) {
      final url = await _desktopWatchUrl(id);
      _cache[cacheKey] = _CachedUrl(url: url, fetchedAt: DateTime.now());
      return url;
    }
  }

  /// Chain [task] onto the single-flight queue. Subsequent callers
  /// wait for the previous task to complete before their own runs.
  /// Failures in one task never block the queue.
  Future<T> _serialize<T>(Future<T> Function() task) async {
    final previous = _inflight;
    final completer = Completer<void>();
    _inflight = completer.future;
    try {
      if (previous != null) {
        try {
          await previous;
        } catch (_) {}
      }
      return await task();
    } finally {
      completer.complete();
      // Clear only if we're still the head — a later task may have
      // already chained on while we ran.
      if (identical(_inflight, completer.future)) {
        _inflight = null;
      }
    }
  }

  /// Stream URL for the trailer of a catalogue item found by search —
  /// the fallback when the provider ships no youtube_trailer field (most
  /// don't). The search result is chosen by [resolveVideoId].
  Future<String?> extractStreamUrlForQuery(
    String title, {
    String? year,
    String? type,
    bool requireAudio = false,
  }) async {
    if (_extractionUnavailable) return null;
    final id = await resolveVideoId(title: title, year: year, type: type);
    if (id == null) return null;
    return extractStreamUrl(id, requireAudio: requireAudio);
  }

  /// Video id for a trailer: the provider's own reference when it names a
  /// real video, otherwise the best-scoring YouTube search result for the
  /// cleaned title (see trailer_matching.dart). Returns null rather than
  /// an unrelated video when nothing names the title.
  Future<String?> resolveVideoId({
    String? directRef,
    required String title,
    String? year,
    String? type,
  }) async {
    final direct = directRef == null ? null : _normalizeId(directRef);
    if (direct != null) return direct;
    if (title.trim().isEmpty) return null;
    final query = trailerSearchQuery(title, year: year, type: type);
    final cached = _searchCache[query];
    if (cached != null &&
        DateTime.now().difference(cached.fetchedAt) < _searchTtl) {
      return cached.videoId;
    }
    return _serialize(() async {
      final again = _searchCache[query];
      if (again != null &&
          DateTime.now().difference(again.fetchedAt) < _searchTtl) {
        return again.videoId;
      }
      final variants = trailerTitleVariants(title);
      String? videoId;
      // youtube_explode can fail to parse a whole results page when one
      // entry is a past live stream ("Streamed 2 years ago"), so a
      // failed page is retried with simpler wordings.
      final queries = <String>{
        query,
        trailerSearchQuery(title, year: year, type: type)
            .replaceAll(' official', '')
            .replaceAll(' series', ''),
        '${trailerTitleVariants(title).last} trailer',
      };
      var anyPage = false;
      for (final q in queries) {
        List<Video> results;
        try {
          results = (await _yt.search.search(q)).take(15).toList();
        } catch (_) {
          continue;
        }
        anyPage = true;
        var bestScore = trailerAcceptScore;
        for (final r in results) {
          if (r.id.value.isEmpty) continue;
          final score = scoreTrailerResult(
            resultTitle: r.title,
            duration: r.duration,
            variants: variants,
            year: year ?? title,
            type: type,
          );
          if (score != null && score >= bestScore) {
            if (videoId == null || score > bestScore) {
              bestScore = score;
              videoId = r.id.value;
            }
          }
        }
        if (videoId != null) break;
      }
      // Network failure: don't cache, the next open retries.
      if (!anyPage) return null;
      _searchCache[query] = _CachedSearch(
        videoId: videoId,
        fetchedAt: DateTime.now(),
      );
      return videoId;
    });
  }

  static bool? _ytDlp;

  /// Whether desktop mpv can open YouTube watch URLs itself. libmpv runs
  /// its ytdl hook when yt-dlp (or youtube-dl) is on PATH; that is the
  /// path that still works now that YouTube refuses the plain stream
  /// clients youtube_explode uses.
  static Future<bool> desktopCanPlayWatchUrls() async {
    if (kIsWeb || !(Platform.isLinux || Platform.isWindows || Platform.isMacOS)) {
      return false;
    }
    if (_ytDlp != null) return _ytDlp!;
    final finder = Platform.isWindows ? 'where' : 'which';
    for (final name in const ['yt-dlp', 'youtube-dl']) {
      try {
        final r = await Process.run(finder, [name]);
        if (r.exitCode == 0) return _ytDlp = true;
      } catch (_) {}
    }
    return _ytDlp = false;
  }

  static String watchUrl(String id) => 'https://www.youtube.com/watch?v=$id';

  static bool isWatchUrl(String url) =>
      url.startsWith('https://www.youtube.com/watch?v=');

  /// YouTube answers every client youtube_explode can impersonate with 403
  /// or a bot check, and phones/TVs have no yt-dlp to fall back on. Their
  /// trailer dialog uses the YouTube embed instead; silent previews skip.
  static bool get _extractionUnavailable =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  Future<String?> _desktopWatchUrl(String id) async =>
      await desktopCanPlayWatchUrls() ? watchUrl(id) : null;

  /// Normalize input into a canonical 11-char video id.
  /// Accepts: bare id, watch URL, youtu.be short URL, embed URL.
  /// Returns null for search URLs and other non-video inputs.
  String? _normalizeId(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return null;

    // Bare 11-char id
    if (RegExp(r'^[A-Za-z0-9_-]{11}$').hasMatch(trimmed)) return trimmed;

    // Search results page can't be played
    if (trimmed.contains('/results?')) return null;

    try {
      return VideoId.parseVideoId(trimmed);
    } catch (_) {
      return null;
    }
  }

  void dispose() {
    _yt.close();
  }
}

class _CachedUrl {
  final String? url;
  final DateTime fetchedAt;
  _CachedUrl({required this.url, required this.fetchedAt});
}

class _CachedSearch {
  final String? videoId;
  final DateTime fetchedAt;
  _CachedSearch({required this.videoId, required this.fetchedAt});
}
