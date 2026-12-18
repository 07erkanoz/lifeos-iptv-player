import 'package:lifeostv/presentation/state/content_language_provider.dart';
import 'package:lifeostv/data/services/media_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/core/tv_focus/tv_focus_branches.dart';
import 'package:lifeostv/core/tv_focus/tv_focus_provider.dart';
import 'package:lifeostv/core/tv_focus/tv_focus_registry.dart';
import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/repositories/content_repository.dart';
import 'package:lifeostv/data/datasources/remote/xtream_api_service.dart';
import 'package:lifeostv/presentation/state/settings_provider.dart';
import 'package:lifeostv/presentation/state/auth_provider.dart';
import 'package:lifeostv/presentation/state/hero_billboard_provider.dart';
import 'package:lifeostv/presentation/widgets/ai/dashboard_greeting.dart';
import 'package:lifeostv/presentation/widgets/ai/ai_lists.dart';
import 'package:lifeostv/presentation/widgets/ai/mood_selector.dart';
import 'package:lifeostv/presentation/widgets/ai/personalized_picks_rail.dart';
import 'package:lifeostv/presentation/widgets/ai/taste_wizard_sheet.dart';
import 'package:lifeostv/presentation/widgets/ai/weekly_digest_banner.dart';
import 'package:lifeostv/presentation/widgets/ai/tonight_chat_sheet.dart';
import 'package:lifeostv/presentation/widgets/content/content_list.dart';
import 'package:lifeostv/presentation/widgets/content/hero_banner.dart';
import 'package:lifeostv/presentation/widgets/content/live_now_on_air_rail.dart';
import 'package:lifeostv/data/repositories/favorites_repository.dart';
import 'package:lifeostv/data/repositories/player_repository.dart';
import 'package:lifeostv/data/repositories/watchlist_repository.dart';
import 'package:lifeostv/presentation/screens/player/video_player_screen.dart';
import 'package:lifeostv/presentation/state/navigation_state.dart';
import 'package:lifeostv/data/services/playback_url_resolver.dart';
import 'package:lifeostv/utils/youtube_trailer.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lifeostv/utils/responsive.dart';
import 'package:lifeostv/utils/platform_utils.dart';
import 'package:lifeostv/core/platform_helper.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool _isSyncing = false;

  // Hero VOD info (fetched when hero item changes)
  HeroVodInfo? _heroVodInfo;
  int? _heroInfoStreamId; // Track which channel the info belongs to

  /// FocusNode for the hero banner so the registry can target it as
  /// the dashboard's branch primary (sidebar → right enters here).
  final FocusNode _heroFocusNode = FocusNode(debugLabel: 'DashboardHero');

  /// Scroll controller for the dashboard list. Used to snap back to the
  /// very top when D-pad focus re-enters the hero — otherwise the hero
  /// stays clipped (the rails' focus-scroll never scrolls *up* past
  /// the hero's top edge).
  final ScrollController _dashScroll = ScrollController();

  void _scrollDashboardToTop() {
    if (!_dashScroll.hasClients) return;
    _dashScroll.animateTo(
      0,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  /// Stable callback registered with [TvFocusRegistry]. Captured once
  /// so register/unregister identity matches across the widget life.
  late final VoidFocusCallback _branchPrimaryCb;

  late final TvFocusRegistry _focusRegistry;

  @override
  void initState() {
    super.initState();
    _focusRegistry = ref.read(tvFocusRegistryProvider);
    _branchPrimaryCb = _focusHero;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _triggerSync();
      _focusRegistry.registerBranchPrimary(
        TvBranchIndex.dashboard,
        _branchPrimaryCb,
      );
      _maybeShowTasteWizard();
    });
  }

  /// Show the AI taste-onboarding wizard exactly once per user.
  ///
  /// Fires only when:
  ///   * the user has a Gemini key configured,
  ///   * the wizard hasn't been completed before, and
  ///   * the AI providers truly have no signal to ground on
  ///     (< 3 favourites AND < 5 history rows).
  ///
  /// Waits 1.2 seconds after first paint so the dashboard finishes
  /// settling before the modal slides up — appearing during the
  /// hero shimmer feels janky.
  Future<void> _maybeShowTasteWizard() async {
    final settings = ref.read(settingsProvider);
    if (!settings.hasAiKey) return;
    if (settings.tasteWizardCompleted) return;

    final db = ref.read(appDatabaseProvider);
    final favCount = await (db.select(db.favorites)..limit(3)).get();
    if (favCount.length >= 3) {
      // Already has favourites — they have a taste profile.
      // Flip the flag so we don't re-check this on every open.
      ref
          .read(settingsProvider.notifier)
          .updateSettings(settings.copyWith(tasteWizardCompleted: true));
      return;
    }
    final histCount = await (db.select(db.playbackProgress)..limit(5)).get();
    if (histCount.length >= 5) {
      ref
          .read(settingsProvider.notifier)
          .updateSettings(settings.copyWith(tasteWizardCompleted: true));
      return;
    }

    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    await TasteWizardSheet.show(context);
  }

  @override
  void dispose() {
    _focusRegistry.unregisterBranchPrimary(
      TvBranchIndex.dashboard,
      _branchPrimaryCb,
    );
    _heroFocusNode.dispose();
    _dashScroll.dispose();
    super.dispose();
  }

  /// Branch-primary target: focus the hero banner so the user lands
  /// on the most prominent action (play / open detail) when they
  /// arrow right out of the sidebar.
  void _focusHero({int attemptsLeft = 8}) {
    if (!mounted) return;
    if (_heroFocusNode.context?.mounted == true &&
        _heroFocusNode.canRequestFocus) {
      _heroFocusNode.requestFocus();
    } else if (attemptsLeft > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusHero(attemptsLeft: attemptsLeft - 1);
      });
    }
  }

  /// Left-edge target wired into every carousel's first item via
  /// [ContentList.onCarouselLeftEdge]. Hands focus back to the main
  /// sidebar through the registry — no findAncestor hack needed.
  void _focusMainSidebar() {
    final ok = _focusRegistry.requestMainSidebar();
    if (!ok) {
      // First-frame fallback before AppSidebar finished registering.
      FocusManager.instance.primaryFocus?.focusInDirection(
        TraversalDirection.left,
      );
    }
  }

  Future<void> _triggerSync({bool manual = false}) async {
    if (_isSyncing) return;
    setState(() => _isSyncing = true);
    try {
      // The coordinator bounds the actual operation, including late writes.
      if (manual) {
        final account = await ref.read(currentAccountProvider.future);
        if (!mounted) return;
        if (account == null) {
          setState(() => _isSyncing = false);
          return;
        }
        final refresh = forceSyncProvider(account.id);
        ref.invalidate(refresh);
        await ref.read(refresh.future);
      } else {
        await ref.read(initialSyncProvider.future);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.connectionFailed),
          ),
        );
      }
    }
    if (mounted) setState(() => _isSyncing = false);
  }

  /// Fetch VOD info when hero item changes
  /// Uses DB cache first - only hits API if no cached data exists
  void _onHeroItemChanged(Channel channel) async {
    // Don't fetch for live channels
    if (channel.type == 'live') {
      setState(() {
        _heroVodInfo = null;
        _heroInfoStreamId = channel.streamId;
      });
      return;
    }

    // If already fetched for this channel, skip
    if (_heroInfoStreamId == channel.streamId && _heroVodInfo != null) return;

    setState(() {
      _heroInfoStreamId = channel.streamId;
    });

    // Check if DB already has cached metadata (genre, plot, backdrop)
    // If yes, use it directly - NO API call needed (server-friendly)
    if (channel.genre != null ||
        channel.plot != null ||
        channel.backdropPath != null) {
      setState(() {
        _heroVodInfo = HeroVodInfo(
          plot: channel.plot,
          genre: channel.genre,
          director: channel.director,
          cast: channel.cast,
          rating: channel.rating,
          youtubeTrailer: channel.youtubeTrailer,
          backdropUrl: channel.backdropPath,
        );
      });
      return; // Already have cached data, skip API
    }

    // No cached data - clear and fetch from API
    setState(() {
      _heroVodInfo = null;
    });

    final account = ref.read(currentAccountProvider).value;
    if (account == null) return;

    final api = ref.read(xtreamApiServiceProvider);

    try {
      Map<String, dynamic>? result;
      if (channel.type == 'movie') {
        result = await api.getVODInfo(
          account.url,
          account.username ?? '',
          account.password ?? '',
          channel.streamId,
        );
      } else if (channel.type == 'series') {
        result = await api.getSeriesInfo(
          account.url,
          account.username ?? '',
          account.password ?? '',
          channel.streamId,
        );
      }

      if (!mounted || _heroInfoStreamId != channel.streamId) return;

      if (result != null) {
        final infoRaw = result['info'];
        final info = infoRaw is Map<String, dynamic> ? infoRaw : null;
        if (info != null) {
          // Keep portrait artwork separate from genuine wide backdrops.
          String? backdrop;
          if (info['backdrop_path'] is List &&
              (info['backdrop_path'] as List).isNotEmpty) {
            backdrop = info['backdrop_path'][0]?.toString();
          }
          final poster =
              info['movie_image']?.toString().trim().isNotEmpty == true
              ? info['movie_image'].toString().trim()
              : info['cover']?.toString().trim().isNotEmpty == true
              ? info['cover'].toString().trim()
              : null;
          final clearBackdrop =
              backdrop == null &&
              poster != null &&
              channel.backdropPath != null;

          final trailer = info['youtube_trailer']?.toString();
          final ratingStr =
              info['rating']?.toString() ?? info['rating_5based']?.toString();
          double? rating = double.tryParse(ratingStr ?? '');
          // Some APIs return rating on 5-based scale
          if (rating != null && rating <= 5 && info['rating_5based'] != null) {
            rating = rating * 2;
          }

          // Duration
          String? duration;
          final dur =
              info['duration']?.toString() ??
              info['episode_run_time']?.toString();
          if (dur != null && dur.isNotEmpty) {
            duration = dur.contains(':') ? dur : '$dur min';
          }

          setState(() {
            _heroVodInfo = HeroVodInfo(
              plot: info['plot']?.toString() ?? info['description']?.toString(),
              genre: info['genre']?.toString(),
              director: info['director']?.toString(),
              cast: info['cast']?.toString(),
              rating: rating,
              duration: duration,
              youtubeTrailer: (trailer != null && trailer.isNotEmpty)
                  ? trailer
                  : null,
              backdropUrl: backdrop ?? poster,
            );
          });

          // Cache ALL metadata to DB for future hero banner use (no repeated API calls)
          final genreStr = info['genre']?.toString();
          final plotStr =
              info['plot']?.toString() ?? info['description']?.toString();
          final directorStr = info['director']?.toString();
          final castStr = info['cast']?.toString();
          if (backdrop != null ||
              poster != null ||
              clearBackdrop ||
              (trailer != null && trailer.isNotEmpty) ||
              (genreStr != null && genreStr.isNotEmpty) ||
              (plotStr != null && plotStr.isNotEmpty)) {
            ref
                .read(contentRepositoryProvider)
                .updateChannelMetadata(
                  channel.streamId,
                  channel.type,
                  backdropPath: backdrop,
                  posterPath: poster,
                  clearBackdrop: clearBackdrop,
                  youtubeTrailer: (trailer != null && trailer.isNotEmpty)
                      ? trailer
                      : null,
                  genre: (genreStr != null && genreStr.isNotEmpty)
                      ? genreStr
                      : null,
                  plot: (plotStr != null && plotStr.isNotEmpty)
                      ? plotStr
                      : null,
                  director: (directorStr != null && directorStr.isNotEmpty)
                      ? directorStr
                      : null,
                  castInfo: (castStr != null && castStr.isNotEmpty)
                      ? castStr
                      : null,
                );
          }
        }
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final recentMoviesAsync = ref.watch(recentChannelsProvider('movie'));
    final recentSeriesAsync = ref.watch(recentChannelsProvider('series'));
    final recentLiveAsync = ref.watch(recentChannelsProvider('live'));
    final favoritesAsync = ref.watch(dashboardFavoritesProvider);
    final watchlistAsync = ref.watch(dashboardWatchlistProvider);
    final continueWatchingAsync = ref.watch(dashboardContinueWatchingProvider);
    final account = ref.watch(currentAccountProvider);

    // Hero items: combine movies + series, prioritize those with backdrop
    final fallbackHeroItems =
        [
          ...?recentMoviesAsync.value?.take(5),
          ...?recentSeriesAsync.value?.take(5),
        ]..sort((a, b) {
          final aHas = a.backdropPath != null ? 0 : 1;
          final bHas = b.backdropPath != null ? 0 : 1;
          return aHas.compareTo(bHas);
        });

    // AI hero billboard — present only when the user has a Gemini
    // key and the provider successfully resolved. Replaces the
    // recent-movies/series hero items with a tighter AI-curated
    // selection that includes per-item hook taglines. Falls back
    // to [fallbackHeroItems] otherwise so the dashboard for non-AI
    // users (or while the provider is loading / failed) looks
    // identical to before this commit.
    final aiBillboard = ref.watch(heroBillboardProvider).value;
    final heroItems = (aiBillboard != null && !aiBillboard.isEmpty)
        ? aiBillboard.channels
        : fallbackHeroItems;
    final aiTaglines = aiBillboard?.taglines;

    // AI assistant entry — only renders when the user has a Gemini
    // key configured. We hide the FAB entirely rather than showing
    // it disabled because the chat has nothing meaningful to do
    // without a key, and a disabled button is a worse signal than no
    // button at all.
    // TV-lite: no AI assistant on Android TV.
    final hasAiKey =
        ref.watch(settingsProvider).hasAiKey && !PlatformHelper.isTV;

    return Scaffold(
      floatingActionButton: hasAiKey
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.auto_awesome),
              label: Text(l10n.aiChatTitle),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const TonightChatSheet(),
              ),
            )
          : null,
      body: Stack(
        children: [
          RefreshIndicator(
            onRefresh: () => _triggerSync(manual: true),
            color: AppColors.primary,
            child: SingleChildScrollView(
              controller: _dashScroll,
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Mobile logo bar — only on mobile, right above hero
                  if (isMobilePlatform)
                    Container(
                      height: 40,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      color: AppColors.background(context),
                      child: Row(
                        children: [
                          Text(
                            'Life',
                            style: TextStyle(
                              color: AppColors.text(context),
                              fontWeight: FontWeight.w300,
                              fontSize: 18,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(width: 1),
                          const Text(
                            'OS',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE5484D),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'TV',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 11,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // AI greeting banner — renders nothing without a
                  // Gemini key (no fallback hardcoded text either,
                  // the dashboard for non-AI users looks unchanged).
                  // Skipped on Android TV: AI is disabled there (TV-lite),
                  // and the extra rows only add focus targets + image
                  // decodes to the most content-dense screen.
                  if (!PlatformHelper.isTV) const DashboardGreeting(),

                  // Hero Banner with VOD info. Wrapped in a focus
                  // watcher: when D-pad focus enters ANY hero control
                  // (Play / Trailer / +List), snap the list back to the
                  // top so the whole hero is shown instead of staying
                  // clipped under the rail the user came from.
                  Focus(
                    canRequestFocus: false,
                    skipTraversal: true,
                    onFocusChange: (hasFocus) {
                      if (hasFocus) _scrollDashboardToTop();
                    },
                    child: HeroBanner(
                      channels: heroItems,
                      vodInfo: _heroVodInfo,
                      onItemChanged: _onHeroItemChanged,
                      onPlay: _playChannel,
                      onDetails: _openDetail,
                      onTrailer: _openTrailer,
                      playFocusNode: _heroFocusNode,
                      onLeftEdge: _focusMainSidebar,
                      aiTaglines: aiTaglines,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Syncing indicator
                  if (_isSyncing)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.horizontalPadding > 12 ? 24 : 12,
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            l10n.syncContent,
                            style: TextStyle(
                              color: AppColors.textSecondary(context),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),

                  // No account warning
                  if (account.value == null && !account.isLoading)
                    _buildNoAccountBanner(context, l10n),

                  const SizedBox(height: 8),

                  // Favorites carousel
                  favoritesAsync.when(
                    data: (channels) => channels.isNotEmpty
                        ? ContentList(
                            title: l10n.myFavorites,
                            icon: Icons.favorite,
                            channels: channels,
                            onChannelTap: (ch) => ch.type == 'live'
                                ? _playChannel(ch)
                                : _openDetail(ch),
                            onChannelFocus: (_) {},
                            onCarouselLeftEdge: _focusMainSidebar,
                          )
                        : const SizedBox.shrink(),
                    loading: () => const SizedBox.shrink(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),

                  // Weekly digest — once-a-week AI banner of new
                  // additions matching the user's taste. Hides
                  // itself when there's no key, no recent content,
                  // or the user dismissed within the last 7 days.
                  if (!PlatformHelper.isTV)
                    WeeklyDigestBanner(onTap: _openDetail),

                  // "Sana Özel" — AI-curated personalised rail.
                  // Hides itself entirely when the user has no
                  // Gemini key, so the dashboard for non-AI users
                  // looks identical to before this commit.
                  if (!PlatformHelper.isTV)
                    PersonalizedPicksRail(onTap: _openDetail),

                  // Mood chip selector — taps spawn an ephemeral
                  // mood-based rail right below the chips. Also
                  // hides itself when no Gemini key is configured.
                  if (!PlatformHelper.isTV) MoodSelector(onTap: _openDetail),

                  // Smart lists: "create" (with a model) and the pinned
                  // lists — on TV too, synced in from other devices.
                  const AiListCreateButton(),
                  AiListRails(
                    onTap: _openDetail,
                    onLeftEdge: _focusMainSidebar,
                  ),

                  // "Şu an canlıda" — EPG-driven rail of live
                  // channels currently broadcasting. Hides itself
                  // when no EPG data is available (rail's own
                  // provider returns []).
                  LiveNowOnAirRail(onTap: (ch) => _openDetail(ch)),

                  // Continue Watching (movies + series with unfinished progress)
                  continueWatchingAsync.when(
                    data: (channels) => channels.isNotEmpty
                        ? ContentList(
                            title: l10n.continueWatching,
                            icon: Icons.play_circle_outline,
                            channels: channels,
                            onChannelTap: (ch) => _openDetail(ch),
                            onChannelFocus: (_) {},
                            onCarouselLeftEdge: _focusMainSidebar,
                            trailing: IconButton(
                              onPressed: _clearContinueWatching,
                              icon: const Icon(Icons.delete_sweep, size: 18),
                              color: AppColors.textTertiary(context),
                              tooltip: l10n.clearHistory,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 32,
                                minHeight: 32,
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                    loading: () => const SizedBox.shrink(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),

                  // Watchlist ("My List") — items the user saved for later.
                  watchlistAsync.when(
                    data: (channels) => channels.isNotEmpty
                        ? ContentList(
                            title: l10n.watchlist,
                            icon: Icons.bookmark_outlined,
                            channels: channels,
                            onChannelTap: (ch) => _openDetail(ch),
                            onChannelFocus: (_) {},
                            onCarouselLeftEdge: _focusMainSidebar,
                          )
                        : const SizedBox.shrink(),
                    loading: () => const SizedBox.shrink(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),

                  // Recently Added Movies → tap opens detail page
                  recentMoviesAsync.when(
                    data: (channels) => ContentList(
                      title: l10n.recentlyAddedMovies,
                      icon: Icons.movie_outlined,
                      channels: channels,
                      onChannelTap: _openDetail,
                      onChannelFocus: (_) {},
                      onCarouselLeftEdge: _focusMainSidebar,
                    ),
                    loading: () => _buildLoadingRow(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),

                  const SizedBox(height: 14),

                  // Recently Added Series → tap opens detail page
                  recentSeriesAsync.when(
                    data: (channels) => ContentList(
                      title: l10n.recentlyAddedSeries,
                      icon: Icons.tv_outlined,
                      channels: channels,
                      onChannelTap: _openDetail,
                      onChannelFocus: (_) {},
                      onCarouselLeftEdge: _focusMainSidebar,
                    ),
                    loading: () => _buildLoadingRow(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),

                  const SizedBox(height: 14),

                  // Live TV Channels → tap plays directly
                  recentLiveAsync.when(
                    data: (channels) => ContentList(
                      title: l10n.liveTV,
                      icon: Icons.live_tv_outlined,
                      channels: channels,
                      onChannelTap: _playChannel,
                      onChannelFocus: (_) {},
                      onCarouselLeftEdge: _focusMainSidebar,
                    ),
                    loading: () => _buildLoadingRow(),
                    error: (_, _) => const SizedBox.shrink(),
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Navigate to detail page (movies/series screen with detail panel open)
  void _openDetail(Channel channel) {
    if (channel.type == 'live') {
      // Live channels play directly
      _playChannel(channel);
      return;
    }

    // Set the pending detail channel so the target screen opens it
    ref.read(pendingDetailChannelProvider.notifier).set(channel);

    // Navigate to the corresponding section (movies or series)
    final shell = StatefulNavigationShell.maybeOf(context);
    if (shell != null) {
      if (channel.type == 'movie') {
        shell.goBranch(2); // Movies tab
      } else if (channel.type == 'series') {
        shell.goBranch(3); // Series tab
      }
    }
  }

  /// Play channel directly
  bool _openingChannel = false;

  Future<void> _playChannel(Channel channel) async {
    if (channel.type == 'series') {
      _openDetail(channel);
      return;
    }
    if (_openingChannel) return;
    final account = ref.read(currentAccountProvider).value;
    if (account == null) {
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noActiveAccount)));
      return;
    }

    _openingChannel = true;
    try {
      final url = await ref
          .read(playbackUrlResolverProvider)
          .resolve(
            account,
            channel,
            quality: ref.read(settingsProvider).streamQuality,
          );
      if (!mounted ||
          ref.read(currentAccountProvider).value?.id != account.id) {
        return;
      }
      final type = channel.type == 'movie'
          ? VideoType.movie
          : channel.type == 'series'
          ? VideoType.series
          : VideoType.live;

      context.push(
        '/player',
        extra: {
          'url': url,
          'httpHeaders': MediaRequest.decode(channel.playbackHeaders),
          'streamId': channel.streamId,
          'accountId': channel.accountId,
          'title': channel.name,
          'type': type,
          'logo': channel.streamIcon,
          'plot': channel.plot,
          'genre': channel.genre,
          'year': channel.year,
          'director': channel.director,
          'cast': channel.cast,
          'rating': channel.rating,
        },
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.streamLoadFailed)),
      );
    } finally {
      _openingChannel = false;
    }
  }

  void _clearContinueWatching() {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated(ctx),
        title: Text(
          l10n.clearHistory,
          style: TextStyle(color: AppColors.text(ctx)),
        ),
        content: Text(
          l10n.clearHistoryConfirm,
          style: TextStyle(color: AppColors.textSecondary(ctx)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () async {
              final repo = ref.read(playerRepositoryProvider);
              await repo.clearAllProgress('movie');
              await repo.clearAllProgress('series');
              if (ctx.mounted) Navigator.pop(ctx);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.historyCleared),
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            child: Text(
              l10n.clearHistory,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  /// Open YouTube trailer.
  /// Falls back to a YouTube search query for "<name> <year> trailer" when
  /// the server (or our DB cache) didn't supply a canonical trailer URL —
  /// guarantees every VOD has a working trailer affordance.
  void _openTrailer(Channel channel) {
    final apiTrailer = _heroVodInfo?.youtubeTrailer;
    if (apiTrailer != null && apiTrailer.trim().isNotEmpty) {
      final url = apiTrailer.startsWith('http')
          ? apiTrailer
          : 'https://www.youtube.com/watch?v=$apiTrailer';
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
      return;
    }
    openTrailerForChannel(channel);
  }

  Widget _buildNoAccountBanner(BuildContext c, AppLocalizations l10n) {
    final isDark = Theme.of(c).brightness == Brightness.dark;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final title = isDark ? AppColors.textDark : AppColors.textLight;
    final body = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: AppColors.accent, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.noAccountFound,
                  style: TextStyle(color: title, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.noAccountWarning,
                  style: TextStyle(color: body, fontSize: 13),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => c.go('/settings'),
            child: Text(l10n.goToSettings),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingRow() {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: context.horizontalPadding > 12 ? 24 : 12,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (_, _) => Container(
          width: 140,
          height: 210,
          decoration: BoxDecoration(
            color: AppColors.surface(context),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}

final recentChannelsProvider = StreamProvider.family<List<Channel>, String>((
  ref,
  type,
) {
  return ref
      .watch(contentRepositoryProvider)
      .watchRecentChannels(
        type,
        // Home rails follow the same language choice as "All movies".
        languages: type == 'live' ? null : ref.watch(contentLanguagesProvider),
      );
});

/// Continue watching: movies + series with unfinished progress, newest
/// first. A PURE pass-through of the Drift stream so it updates the
/// instant a progress row is written/synced.
///
/// (Previously this piped every emission through a Gemini "rerank" call
/// with an `await for` loop. That blocked the loop on each network
/// round-trip — so a slow/failing rerank froze the rail and new watches
/// never appeared — and any settings write could dispose the generator
/// mid-await and kill it. Most-recent-first is the expected order
/// anyway, so the AI reorder is dropped for reliability.)
final dashboardContinueWatchingProvider = StreamProvider<List<Channel>>((ref) {
  // select() so only THIS flag rebuilds the provider, not every setting.
  if (!ref.watch(settingsProvider.select((s) => s.continueWatchingEnabled))) {
    return Stream.value(const <Channel>[]);
  }
  return ref.watch(contentRepositoryProvider).watchAllContinueWatching();
});

/// Combined watchlist provider: movies + series the user saved for later,
/// joined with the channel rows so PosterCard can render them. Mirrors the
/// favorites pattern (asyncMap over the watchlist stream → channel lookup).
final dashboardWatchlistProvider = StreamProvider<List<Channel>>((ref) {
  final wlRepo = ref.watch(watchlistRepositoryProvider);
  final contentRepo = ref.watch(contentRepositoryProvider);

  return wlRepo.watchAll().asyncMap((items) async {
    if (items.isEmpty) return <Channel>[];

    final movieIds = items
        .where((w) => w.streamType == 'movie')
        .map((w) => w.streamId)
        .toList();
    final seriesIds = items
        .where((w) => w.streamType == 'series')
        .map((w) => w.streamId)
        .toList();

    final chunks = await Future.wait([
      if (movieIds.isNotEmpty)
        contentRepo.watchFavoriteChannels('movie', movieIds).first
      else
        Future.value(<Channel>[]),
      if (seriesIds.isNotEmpty)
        contentRepo.watchFavoriteChannels('series', seriesIds).first
      else
        Future.value(<Channel>[]),
    ]);

    final channels = <Channel>[...chunks[0], ...chunks[1]];

    // Preserve watchlist order (newest-first).
    final order = <String, int>{
      for (var i = 0; i < items.length; i++)
        '${items[i].streamType}:${items[i].streamId}': i,
    };
    channels.sort((a, b) {
      final ai = order['${a.type}:${a.streamId}'] ?? 1 << 20;
      final bi = order['${b.type}:${b.streamId}'] ?? 1 << 20;
      return ai.compareTo(bi);
    });

    return channels;
  });
});

/// Combined favorites provider: watches all favorites, then joins with channels for full data
final dashboardFavoritesProvider = StreamProvider<List<Channel>>((ref) {
  final favRepo = ref.watch(favoritesRepositoryProvider);
  final contentRepo = ref.watch(contentRepositoryProvider);

  return favRepo.watchAllFavorites().asyncMap((favs) async {
    if (favs.isEmpty) return <Channel>[];

    final movieIds = favs
        .where((f) => f.streamType == 'movie')
        .map((f) => f.streamId)
        .toList();
    final seriesIds = favs
        .where((f) => f.streamType == 'series')
        .map((f) => f.streamId)
        .toList();
    final liveIds = favs
        .where((f) => f.streamType == 'live')
        .map((f) => f.streamId)
        .toList();

    final chunks = await Future.wait([
      if (movieIds.isNotEmpty)
        contentRepo.watchFavoriteChannels('movie', movieIds).first
      else
        Future.value(<Channel>[]),
      if (seriesIds.isNotEmpty)
        contentRepo.watchFavoriteChannels('series', seriesIds).first
      else
        Future.value(<Channel>[]),
      if (liveIds.isNotEmpty)
        contentRepo.watchFavoriteChannels('live', liveIds).first
      else
        Future.value(<Channel>[]),
    ]);

    final channels = <Channel>[...chunks[0], ...chunks[1], ...chunks[2]];

    // Keep dashboard order aligned with favorites table (latest first).
    final order = <String, int>{
      for (var i = 0; i < favs.length; i++)
        '${favs[i].streamType}:${favs[i].streamId}': i,
    };
    channels.sort((a, b) {
      final ai = order['${a.type}:${a.streamId}'] ?? 1 << 20;
      final bi = order['${b.type}:${b.streamId}'] ?? 1 << 20;
      return ai.compareTo(bi);
    });

    return channels;
  });
});
