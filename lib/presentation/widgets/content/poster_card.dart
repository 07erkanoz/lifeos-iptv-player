import 'package:lifeostv/core/managed_player.dart';
import 'package:lifeostv/core/playback_signal.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:lifeostv/config/theme.dart';
import 'package:lifeostv/core/platform_helper.dart';
import 'package:lifeostv/data/datasources/local/database.dart';
import 'package:lifeostv/data/services/youtube_trailer_service.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';

class PosterCard extends StatefulWidget {
  final Channel channel;
  final VoidCallback? onTap;
  final VoidCallback? onFocus;
  final double width;
  final double height;
  final bool showNewBadge;

  /// Fires when the user presses D-pad left on this card. Only set
  /// by parents (e.g. [ContentList]) for the leftmost item in a
  /// horizontal carousel so focus can hand off to the main sidebar
  /// instead of falling through to Flutter's default traversal,
  /// which on dashboard layouts often strands focus on a sibling
  /// row instead of jumping out of the content area.
  final VoidCallback? onLeftEdge;

  const PosterCard({
    super.key,
    required this.channel,
    this.onTap,
    this.onFocus,
    this.width = 150,
    this.height = 220,
    this.showNewBadge = false,
    this.onLeftEdge,
  });

  @override
  State<PosterCard> createState() => _PosterCardState();
}

class _PosterCardState extends State<PosterCard> with SingleTickerProviderStateMixin {
  // Shared across all cards — see boxShadow note in build().
  static final List<BoxShadow> _activeShadows = [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.18),
      blurRadius: 18,
      spreadRadius: 1,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.32),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];
  static final List<BoxShadow> _idleShadows = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.24),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ];

  // Desktop: subtle Netflix lift (1.08x). TV: bigger pop (1.12x) so
  // the active card reads from a couch's distance — pulled from
  // PlatformHelper.focusedScale.
  double get _hoverScale => PlatformHelper.focusedScale;
  static const double _hoverLift = -8;
  static const double _hoverInset = 12;

  bool _isFocused = false;
  bool _isHovered = false;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _liftAnimation;

  // ── Hover/focus trailer preview state ──
  Timer? _trailerScheduleTimer;
  Player? _trailerPlayer;
  VideoController? _trailerController;
  int _trailerRequestId = 0;
  bool _trailerVisible = false;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      // Snap the focus scale/lift instantly on Android TV — the animated
      // re-composite on every D-pad focus move is wasted work on weak TV
      // GPUs, and the focus ring + size pop read fine without the tween.
      duration: PlatformHelper.isTV
          ? Duration.zero
          : const Duration(milliseconds: 180),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: _hoverScale).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutCubic),
    );
    _liftAnimation = Tween<double>(begin: 0, end: _hoverLift).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _trailerScheduleTimer?.cancel();
    _disposeTrailerPlayer();
    _scaleController.dispose();
    super.dispose();
  }

  // ─────────────── Trailer preview ───────────────

  /// Start the 600ms debounce. If the user keeps hovering past that
  /// window, extraction kicks in. Short hovers (mouse passing through)
  /// never burn a YouTube request.
  ///
  /// **TV mode skips this entirely.** D-pad navigation moves focus
  /// deliberately and rapidly — spinning up a new Player on every
  /// card focus would compete with the main IPTV decoder for the GPU
  /// and burn battery on Android TV sticks. Hero / detail screens
  /// still autoplay trailers in their own widgets; PosterCard stays
  /// quiet to keep browsing snappy.
  void _scheduleTrailerPreview() {
    _trailerScheduleTimer?.cancel();
    if (widget.channel.type == 'live') return; // no trailers for live TV
    if (PlatformHelper.isTV) return;

    final reqId = ++_trailerRequestId;
    _trailerScheduleTimer = Timer(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      if (!(_isHovered || _isFocused)) return;
      _startTrailerPreview(reqId);
    });
  }

  Future<void> _startTrailerPreview(int reqId) async {
    final ch = widget.channel;
    final directRef = ch.youtubeTrailer;

    String? streamUrl;
    try {
      if (directRef != null && directRef.trim().isNotEmpty) {
        streamUrl =
            await YouTubeTrailerService.instance.extractStreamUrl(directRef);
      } else {
        streamUrl = await YouTubeTrailerService.instance
            .extractStreamUrlForQuery(ch.name, year: ch.year, type: ch.type);
      }
    } catch (_) {
      return;
    }
    if (!mounted) return;
    if (reqId != _trailerRequestId || playbackActiveNotifier.value) return;
    if (!(_isHovered || _isFocused)) return;
    if (streamUrl == null) return;

    final player = ManagedPlayer(preview: true);
    final controller = VideoController(player);
    try {
      await player.setVolume(0);
      await player.setPlaylistMode(PlaylistMode.loop);
      await player.open(Media(streamUrl), play: true);
    } catch (_) {
      player.dispose();
      return;
    }

    if (!mounted ||
        reqId != _trailerRequestId ||
        !(_isHovered || _isFocused)) {
      player.dispose();
      return;
    }

    setState(() {
      _trailerPlayer = player;
      _trailerController = controller;
      _trailerVisible = true;
    });
  }

  void _stopTrailerPreview() {
    _trailerScheduleTimer?.cancel();
    if (mounted && _trailerVisible) {
      setState(() => _trailerVisible = false);
    }
    _disposeTrailerPlayer();
  }

  void _disposeTrailerPlayer() {
    final p = _trailerPlayer;
    _trailerPlayer = null;
    _trailerController = null;
    p?.dispose();
  }

  void _setActive(bool active) {
    if (active) {
      if (_scaleController.status != AnimationStatus.forward &&
          _scaleController.status != AnimationStatus.completed) {
        _scaleController.forward();
      }
    } else {
      if (_scaleController.status != AnimationStatus.reverse &&
          _scaleController.status != AnimationStatus.dismissed) {
        _scaleController.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = _isFocused || _isHovered;
    final card = AnimatedContainer(
      // Instant on TV — the border switch shouldn't tween on every D-pad
      // move (the focus ring is the affordance, not motion).
      duration: PlatformHelper.isTV
          ? Duration.zero
          : const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isActive ? AppColors.primary : AppColors.borderDark,
          width: 1.5,
        ),
        // On Android TV draw NO drop-shadow at all (idle or active): a
        // grid of blurred shadows is a real per-frame compositing cost on
        // weak TV GPUs, and the border already marks the focused tile.
        boxShadow: PlatformHelper.isTV
            ? const <BoxShadow>[]
            : (isActive ? _activeShadows : _idleShadows),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image or Placeholder
            widget.channel.streamIcon != null && widget.channel.streamIcon!.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: widget.channel.streamIcon!,
                    fit: BoxFit.cover,
                    // Decode posters down to ~poster width instead of
                    // their full source resolution. A grid of full-res
                    // decodes is a major jank + memory source on weak
                    // Android TV GPUs; 320 px is plenty for a poster
                    // tile and slashes decode cost.
                    memCacheWidth: 320,
                    placeholder: (_, _) => _buildShimmer(),
                    errorWidget: (_, _, _) => _buildPlaceholder(),
                  )
                : _buildPlaceholder(),

            // Hover/focus trailer preview (fades in once extracted)
            if (_trailerController != null)
              AnimatedOpacity(
                opacity: _trailerVisible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 350),
                child: Video(
                  controller: _trailerController!,
                  fill: Colors.black,
                  controls: NoVideoControls,
                  fit: BoxFit.cover,
                ),
              ),

            // Bottom gradient
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      Colors.black.withValues(alpha:0.8),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Title
            Positioned(
              bottom: 10,
              left: 10,
              right: 10,
              child: Text(
                widget.channel.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  shadows: [Shadow(color: Colors.black, blurRadius: 6)],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Type badge (top-left)
            Positioned(
              top: 8,
              left: 8,
              child: Row(
                children: [
                  // Type badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: _typeBadgeColor(widget.channel.type),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      _typeBadgeLabel(widget.channel.type),
                      style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w800, letterSpacing: 0.3),
                    ),
                  ),
                  // Year badge
                  if (widget.channel.year != null) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        widget.channel.year!,
                        style: const TextStyle(color: Colors.white70, fontSize: 9, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Rating badge (top-right)
            if (widget.channel.rating != null && widget.channel.rating! > 0)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withValues(alpha:0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: AppColors.gold, size: 10),
                      const SizedBox(width: 2),
                      Text(
                        widget.channel.rating!.toStringAsFixed(1),
                        style: const TextStyle(color: AppColors.gold, fontSize: 10, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ),

            // New episodes badge
            if (widget.showNewBadge)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.red.shade600,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    AppLocalizations.of(context)?.newLabel ?? 'NEW',
                    style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    return Focus(
      onFocusChange: (focused) {
        if (_isFocused != focused) {
          setState(() => _isFocused = focused);
        }
        _setActive(focused || _isHovered);
        if (focused) {
          widget.onFocus?.call();
          _scheduleTrailerPreview();
          // Auto-scroll to show focused card (D-pad/keyboard navigation)
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Scrollable.ensureVisible(
                context,
                alignment: 0.3,
                duration: const Duration(milliseconds: 200),
              );
            }
          });
        } else if (!_isHovered) {
          _stopTrailerPreview();
        }
      },
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.select ||
              event.logicalKey == LogicalKeyboardKey.enter) {
            widget.onTap?.call();
            return KeyEventResult.handled;
          }
          // Leftmost-item edge case: the carousel parent passes
          // onLeftEdge only for index 0, so the cell itself can
          // safely fire it on every Left press it receives.
          if (event.logicalKey == LogicalKeyboardKey.arrowLeft &&
              widget.onLeftEdge != null) {
            widget.onLeftEdge!();
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: MouseRegion(
        // TV mode has no real mouse; opting out of click-cursor +
        // hover handlers prevents a stray "I have a mouse" remote
        // mode from racing the focus state and triggering a trailer
        // preview the user can't dismiss.
        cursor: PlatformHelper.useHoverEffects
            ? SystemMouseCursors.click
            : MouseCursor.defer,
        onEnter: PlatformHelper.useHoverEffects
            ? (_) {
                if (_isHovered) return;
                setState(() => _isHovered = true);
                _setActive(true);
                widget.onFocus?.call();
                _scheduleTrailerPreview();
              }
            : null,
        onExit: PlatformHelper.useHoverEffects
            ? (_) {
                if (!_isHovered) return;
                setState(() => _isHovered = false);
                _setActive(_isFocused);
                if (!_isFocused) _stopTrailerPreview();
              }
            : null,
        child: GestureDetector(
          onTap: widget.onTap,
          child: SizedBox(
            width: widget.width + (_hoverInset * 2),
            height: widget.height + (_hoverInset * 2),
            child: Center(
              child: AnimatedBuilder(
                animation: _scaleController,
                child: RepaintBoundary(child: card),
                builder: (_, child) => Transform.translate(
                  offset: Offset(0, _liftAnimation.value),
                  child: Transform.scale(
                    scale: _scaleAnimation.value,
                    alignment: Alignment.center,
                    transformHitTests: false,
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Color _typeBadgeColor(String type) {
    switch (type) {
      case 'live': return Colors.red.shade700;
      case 'movie': return Colors.blue.shade700;
      case 'series': return Colors.purple.shade700;
      default: return Colors.grey.shade700;
    }
  }

  String _typeBadgeLabel(String type) {
    final l10n = AppLocalizations.of(context);
    switch (type) {
      case 'live': return l10n?.live ?? 'LIVE';
      case 'movie': return l10n?.movie ?? 'MOVIE';
      case 'series': return l10n?.seriesLabel ?? 'SERIES';
      default: return type.toUpperCase();
    }
  }

  Widget _buildShimmer() {
    // On Android TV, a grid load means dozens of these on screen at
    // once. A spinning CircularProgressIndicator repaints every frame
    // per card — a real drain on weak TV GPUs. Use a flat placeholder
    // there; keep the spinner on phone/desktop.
    if (PlatformHelper.isTV) {
      return Container(color: AppColors.surfaceElevatedDark);
    }
    return Container(
      color: AppColors.surfaceElevatedDark,
      child: Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    final name = widget.channel.name;
    final initials = name.length >= 2 ? name.substring(0, 2).toUpperCase() : name.toUpperCase();

    return Container(
      color: AppColors.surfaceElevatedDark,
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: AppColors.textTertiaryDark,
            fontSize: 28,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}
