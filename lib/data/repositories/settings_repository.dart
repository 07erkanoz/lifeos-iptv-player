import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:lifeostv/domain/models/app_settings.dart';
import 'package:lifeostv/main.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_repository.g.dart';

class SettingsRepository {
  final SharedPreferences _prefs;

  SettingsRepository(this._prefs);

  static const _keyTheme = 'theme_mode';
  static const _keyLang = 'app_language';
  static const _keyHwAccel = 'hw_accel';
  static const _keyBuffer = 'buffer_duration';
  static const _keyStreamQuality = 'stream_quality';
  static const _keyDefaultAccount = 'default_account_id';
  static const _keyAutoNextEpisode = 'auto_next_episode';
  static const _keyAutoHideAdult = 'auto_hide_adult';
  static const _keyContinueWatching = 'continue_watching_enabled';
  static const _keyShowSkipIntro = 'show_skip_intro_button';
  static const _keyIntroSkipSeconds = 'intro_skip_default_seconds';
  static const _keyShowTrailer = 'show_trailer';
  static const _keyTasteWizardDone = 'taste_wizard_completed';
  static const _keyLastDigestDismissed = 'last_digest_dismissed_at';
  static const _keyParentalEnabled = 'parental_control_enabled';
  static const _keyParentalPin = 'parental_pin';
  static const _keyOpenSubsApiKey = 'opensubtitles_api_key';
  static const _keyGeminiApiKey = 'gemini_api_key';
  static const _keyAiCliProvider = 'ai_cli_provider';
  static const _keyAiCliModel = 'ai_cli_model'; // before per-CLI choices
  static const _keyAiCliChoices = 'ai_cli_choices';
  static const _keyContentLanguages = 'content_languages';
  static const _keySubtitleLang = 'subtitle_preferred_lang';
  static const _keySubtitleFontSize = 'subtitle_font_size';
  static const _keySubtitleColor = 'subtitle_color';
  static const _keySubtitleBold = 'subtitle_bold';
  static const _keySubtitleBg = 'subtitle_background_enabled';
  static const _keyLastAudioLang = 'player_last_audio_lang';
  static const _keyLastAudioTitle = 'player_last_audio_title';
  static const _keyLastSubLang = 'player_last_subtitle_lang';
  static const _keyLastSubTitle = 'player_last_subtitle_title';
  static const _keyFullscreenMode = 'fullscreen_mode';
  static const _keyHeroTrailerOnMobile = 'hero_trailer_on_mobile';
  static const _keyAutoSyncEnabled = 'auto_sync_enabled';
  static const _keyCatalogEnrichment = 'catalog_enrichment_enabled';
  static const _keyVideoFitMode = 'video_fit_mode';

  /// Per-CLI model/effort; a model saved before choices were per CLI
  /// moves to the CLI that was selected then.
  Map<String, String> _aiCliChoices() {
    final out = <String, String>{};
    try {
      final raw = _prefs.getString(_keyAiCliChoices);
      final d = raw == null ? null : jsonDecode(raw);
      if (d is Map) {
        d.forEach((k, v) {
          if (k is String && v is String && v.trim().isNotEmpty) out[k] = v;
        });
      }
    } catch (_) {}
    final legacy = _prefs.getString(_keyAiCliModel)?.trim();
    final provider = _prefs.getString(_keyAiCliProvider) ?? 'none';
    if (legacy != null &&
        legacy.isNotEmpty &&
        provider != 'none' &&
        !out.containsKey('$provider.model')) {
      out['$provider.model'] = legacy;
    }
    return out;
  }

  AppSettings loadSettings() {
    final themeIndex = _prefs.getInt(_keyTheme) ?? 2; // Default dark
    final langIndex = _prefs.getInt(_keyLang) ?? 0;
    final qualityIndex = _prefs.getInt(_keyStreamQuality) ?? 0; // Default auto

    return AppSettings(
      themeMode: AppThemeMode.values[themeIndex.clamp(0, AppThemeMode.values.length - 1)],
      language: AppLanguage.values[langIndex.clamp(0, AppLanguage.values.length - 1)],
      hardwareAcceleration: _prefs.getBool(_keyHwAccel) ?? true,
      bufferDuration: _prefs.getInt(_keyBuffer) ?? 30,
      streamQuality: StreamQuality.values[qualityIndex.clamp(0, StreamQuality.values.length - 1)],
      autoNextEpisode: _prefs.getBool(_keyAutoNextEpisode) ?? true,
      autoHideAdult: _prefs.getBool(_keyAutoHideAdult) ?? true,
      continueWatchingEnabled: _prefs.getBool(_keyContinueWatching) ?? true,
      showSkipIntroButton: _prefs.getBool(_keyShowSkipIntro) ?? true,
      introSkipDefaultSeconds: _prefs.getInt(_keyIntroSkipSeconds) ?? 90,
      showTrailer: _prefs.getBool(_keyShowTrailer) ?? true,
      tasteWizardCompleted: _prefs.getBool(_keyTasteWizardDone) ?? false,
      lastDigestDismissedAt: () {
        final raw = _prefs.getInt(_keyLastDigestDismissed);
        return raw == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(raw);
      }(),
      parentalControlEnabled: _prefs.getBool(_keyParentalEnabled) ?? false,
      parentalPin: _prefs.getString(_keyParentalPin),
      opensubtitlesApiKey: _prefs.getString(_keyOpenSubsApiKey),
      geminiApiKey: _prefs.getString(_keyGeminiApiKey),
      aiCliProvider: _prefs.getString(_keyAiCliProvider) ?? 'none',
      aiCliChoices: _aiCliChoices(),
      contentLanguages: _prefs.getStringList(_keyContentLanguages),
      subtitlePreferredLanguage: _prefs.getString(_keySubtitleLang) ?? 'tr',
      subtitleFontSize: _prefs.getInt(_keySubtitleFontSize) ?? 55,
      subtitleColor: _prefs.getString(_keySubtitleColor) ?? '#FFFFFF',
      subtitleBold: _prefs.getBool(_keySubtitleBold) ?? false,
      subtitleBackgroundEnabled: _prefs.getBool(_keySubtitleBg) ?? false,
      lastPlayerAudioLanguage: _prefs.getString(_keyLastAudioLang),
      lastPlayerAudioTitle: _prefs.getString(_keyLastAudioTitle),
      lastPlayerSubtitleLanguage: _prefs.getString(_keyLastSubLang),
      lastPlayerSubtitleTitle: _prefs.getString(_keyLastSubTitle),
      defaultAccountId: _prefs.getInt(_keyDefaultAccount),
      fullscreenMode: _prefs.getBool(_keyFullscreenMode) ?? false,
      heroTrailerOnMobile:
          _prefs.getBool(_keyHeroTrailerOnMobile) ?? false,
      autoSyncEnabled: _prefs.getBool(_keyAutoSyncEnabled) ?? false,
      catalogEnrichmentEnabled:
          _prefs.getBool(_keyCatalogEnrichment) ?? true,
      videoFitMode: _prefs.getString(_keyVideoFitMode) ?? 'contain',
    );
  }

  Future<void> saveSettings(AppSettings settings) async {
    await _prefs.setInt(_keyTheme, settings.themeMode.index);
    await _prefs.setInt(_keyLang, settings.language.index);
    await _prefs.setBool(_keyHwAccel, settings.hardwareAcceleration);
    await _prefs.setInt(_keyBuffer, settings.bufferDuration);
    await _prefs.setInt(_keyStreamQuality, settings.streamQuality.index);
    await _prefs.setBool(_keyAutoNextEpisode, settings.autoNextEpisode);
    await _prefs.setBool(_keyAutoHideAdult, settings.autoHideAdult);
    await _prefs.setBool(_keyContinueWatching, settings.continueWatchingEnabled);
    await _prefs.setBool(_keyShowSkipIntro, settings.showSkipIntroButton);
    await _prefs.setInt(
        _keyIntroSkipSeconds, settings.introSkipDefaultSeconds);
    await _prefs.setBool(_keyShowTrailer, settings.showTrailer);
    await _prefs.setBool(_keyTasteWizardDone, settings.tasteWizardCompleted);
    if (settings.lastDigestDismissedAt != null) {
      await _prefs.setInt(_keyLastDigestDismissed,
          settings.lastDigestDismissedAt!.millisecondsSinceEpoch);
    } else {
      await _prefs.remove(_keyLastDigestDismissed);
    }
    await _prefs.setBool(_keyParentalEnabled, settings.parentalControlEnabled);
    if (settings.parentalPin != null) {
      await _prefs.setString(_keyParentalPin, settings.parentalPin!);
    }
    if (settings.opensubtitlesApiKey != null) {
      await _prefs.setString(_keyOpenSubsApiKey, settings.opensubtitlesApiKey!);
    }
    // Gemini key needs an explicit `remove` branch because the
    // "Clear key" button in settings flows through copyWith with
    // `clearGeminiApiKey: true`, leaving the field null.
    final geminiKey = settings.geminiApiKey;
    if (geminiKey != null && geminiKey.isNotEmpty) {
      await _prefs.setString(_keyGeminiApiKey, geminiKey);
    } else {
      await _prefs.remove(_keyGeminiApiKey);
    }
    await _prefs.setString(_keyAiCliProvider, settings.aiCliProvider);
    final langs = settings.contentLanguages;
    if (langs != null) {
      await _prefs.setStringList(_keyContentLanguages, langs);
    } else {
      await _prefs.remove(_keyContentLanguages);
    }
    await _prefs.setString(
      _keyAiCliChoices,
      jsonEncode(settings.aiCliChoices),
    );
    await _prefs.remove(_keyAiCliModel);
    await _prefs.setString(_keySubtitleLang, settings.subtitlePreferredLanguage);
    await _prefs.setInt(_keySubtitleFontSize, settings.subtitleFontSize);
    await _prefs.setString(_keySubtitleColor, settings.subtitleColor);
    await _prefs.setBool(_keySubtitleBold, settings.subtitleBold);
    await _prefs.setBool(_keySubtitleBg, settings.subtitleBackgroundEnabled);
    if (settings.lastPlayerAudioLanguage != null) {
      await _prefs.setString(_keyLastAudioLang, settings.lastPlayerAudioLanguage!);
    } else {
      await _prefs.remove(_keyLastAudioLang);
    }
    if (settings.lastPlayerAudioTitle != null) {
      await _prefs.setString(_keyLastAudioTitle, settings.lastPlayerAudioTitle!);
    } else {
      await _prefs.remove(_keyLastAudioTitle);
    }
    if (settings.lastPlayerSubtitleLanguage != null) {
      await _prefs.setString(_keyLastSubLang, settings.lastPlayerSubtitleLanguage!);
    } else {
      await _prefs.remove(_keyLastSubLang);
    }
    if (settings.lastPlayerSubtitleTitle != null) {
      await _prefs.setString(_keyLastSubTitle, settings.lastPlayerSubtitleTitle!);
    } else {
      await _prefs.remove(_keyLastSubTitle);
    }
    if (settings.defaultAccountId != null) {
      await _prefs.setInt(_keyDefaultAccount, settings.defaultAccountId!);
    }
    await _prefs.setBool(_keyFullscreenMode, settings.fullscreenMode);
    await _prefs.setBool(
        _keyHeroTrailerOnMobile, settings.heroTrailerOnMobile);
    await _prefs.setBool(_keyAutoSyncEnabled, settings.autoSyncEnabled);
    await _prefs.setBool(
        _keyCatalogEnrichment, settings.catalogEnrichmentEnabled);
    await _prefs.setString(_keyVideoFitMode, settings.videoFitMode);
  }

  Future<void> setDefaultAccount(int accountId) async {
    await _prefs.setInt(_keyDefaultAccount, accountId);
  }
}

@riverpod
SettingsRepository settingsRepository(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SettingsRepository(prefs);
}
