import 'package:lifeostv/core/managed_player.dart';
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lifeostv/core/platform_helper.dart';
import 'package:lifeostv/data/services/youtube_trailer_service.dart';
import 'package:lifeostv/l10n/generated/app_localizations.dart';
import 'package:lifeostv/utils/youtube_trailer.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

/// Android and iOS play trailers through YouTube's own embedded player.
/// YouTube stopped serving plain stream URLs to the clients
/// youtube_explode impersonates (every one now answers 403 or "sign in
/// to confirm you're not a bot"), so extraction can no longer feed the
/// native decoder there. The embed is the supported path and needs no
/// key; it wants a real https origin as referrer or it shows error 153.
bool get trailerUsesEmbed =>
    !kIsWeb && (Platform.isAndroid || Platform.isIOS);

const _embedOrigin = 'https://lifeos.com.tr';

String youtubeEmbedHtml(String videoId) {
  final src = Uri.https('www.youtube.com', '/embed/$videoId', {
    'autoplay': '1',
    'playsinline': '1',
    'rel': '0',
    'modestbranding': '1',
    'fs': '1',
    'enablejsapi': '1',
    'origin': _embedOrigin,
  });
  return '''<!DOCTYPE html><html><head>
<meta name="viewport" content="width=device-width,initial-scale=1">
<style>html,body{margin:0;height:100%;background:#000;overflow:hidden}
iframe{position:absolute;inset:0;border:0;width:100%;height:100%}</style>
</head><body><iframe src="$src"
allow="autoplay; encrypted-media; fullscreen; picture-in-picture"
referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
</body></html>''';
}

({double width, double height}) computeExpandedTrailerSize(
  Size viewport, {
  double scale = 0.9,
}) {
  final maxW = viewport.width * scale;
  final maxH = viewport.height * scale;
  double w = maxW;
  double h = w * 9 / 16;
  if (h > maxH) {
    h = maxH;
    w = h * 16 / 9;
  }
  return (width: w, height: h);
}

Future<void> showExpandedTrailer(
  BuildContext context, {
  required String? directTrailerRef,
  required String searchTitle,
  required String? searchYear,
  required String channelType,
}) {
  return showDialog<void>(
    context: context,
    barrierColor: Colors.black87,
    builder: (_) => _ExpandedTrailerDialog(
      directTrailerRef: directTrailerRef,
      searchTitle: searchTitle,
      searchYear: searchYear,
      channelType: channelType,
    ),
  );
}

class _ExpandedTrailerDialog extends StatefulWidget {
  const _ExpandedTrailerDialog({
    required this.directTrailerRef,
    required this.searchTitle,
    required this.searchYear,
    required this.channelType,
  });

  final String? directTrailerRef;
  final String searchTitle;
  final String? searchYear;
  final String channelType;

  @override
  State<_ExpandedTrailerDialog> createState() => _ExpandedTrailerDialogState();
}

class _ExpandedTrailerDialogState extends State<_ExpandedTrailerDialog> {
  final FocusNode _closeFocus = FocusNode(debugLabel: 'TrailerClose');
  final FocusNode _retryFocus = FocusNode(debugLabel: 'TrailerRetry');
  WebViewController? _webView;
  Player? _mediaPlayer;
  VideoController? _mediaController;
  StreamSubscription<String>? _errorSubscription;
  Timer? _startupTimer;
  bool _loading = true;
  bool _failed = false;
  bool _playing = false;
  int _request = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _closeFocus.requestFocus();
    });
    _load();
  }

  @override
  void dispose() {
    ++_request;
    _disposePlayers();
    _closeFocus.dispose();
    _retryFocus.dispose();
    super.dispose();
  }

  void _disposePlayers() {
    _startupTimer?.cancel();
    _startupTimer = null;
    _errorSubscription?.cancel();
    _errorSubscription = null;
    final web = _webView;
    _webView = null;
    // Blank the page so the embed's audio stops before the platform
    // view is torn down.
    if (web != null) unawaited(web.loadHtmlString('').catchError((_) {}));
    _mediaPlayer?.dispose();
    _mediaPlayer = null;
    _mediaController = null;
  }

  Future<void> _load() async {
    final request = ++_request;
    _disposePlayers();
    setState(() {
      _loading = true;
      _failed = false;
      _playing = false;
    });
    try {
      if (widget.channelType == 'live') throw StateError('No live trailer');
      final service = YouTubeTrailerService.instance;
      if (trailerUsesEmbed) {
        final id = await service
            .resolveVideoId(
              directRef: widget.directTrailerRef,
              title: widget.searchTitle,
              year: widget.searchYear,
              type: widget.channelType,
            )
            .timeout(const Duration(seconds: 10), onTimeout: () => null);
        if (!mounted || request != _request) return;
        if (id == null) throw StateError('No trailer found');
        _webView = await _createEmbed(id);
        if (!mounted || request != _request) return;
        setState(() {
          _loading = false;
          _playing = true;
        });
        return;
      }

      String? url;
      final ref = widget.directTrailerRef;
      if (ref != null && ref.trim().isNotEmpty) {
        url = await service
            .extractStreamUrl(ref, requireAudio: true)
            .timeout(const Duration(seconds: 8), onTimeout: () => null);
      }
      if (url == null && widget.searchTitle.trim().isNotEmpty) {
        url = await service
            .extractStreamUrlForQuery(
              widget.searchTitle,
              year: widget.searchYear,
              type: widget.channelType,
              requireAudio: true,
            )
            .timeout(const Duration(seconds: 12), onTimeout: () => null);
      }
      if (!mounted || request != _request) return;
      if (url == null) {
        // Nothing can play it in-app: open YouTube instead of showing an
        // error the user can do nothing about.
        await _openOnYouTube();
        if (mounted) Navigator.of(context).pop();
        return;
      }

      final player = ManagedPlayer();
      _mediaPlayer = player;
      _mediaController = VideoController(player);
      _errorSubscription = player.stream.error.listen((_) {
        if (mounted && request == _request) _showFailure();
      });
      await player.setPlaylistMode(PlaylistMode.loop);
      await player
          .open(Media(url), play: true)
          .timeout(Duration(
            seconds: YouTubeTrailerService.isWatchUrl(url) ? 25 : 15,
          ));
      if (!mounted || request != _request || _failed) return;
      setState(() {
        _loading = false;
        _playing = true;
      });
    } catch (_) {
      if (mounted && request == _request) _showFailure();
    }
  }

  Future<WebViewController> _createEmbed(String videoId) async {
    final PlatformWebViewControllerCreationParams params =
        WebViewPlatform.instance is WebKitWebViewPlatform
        ? WebKitWebViewControllerCreationParams(
            allowsInlineMediaPlayback: true,
            mediaTypesRequiringUserAction: const {},
          )
        : const PlatformWebViewControllerCreationParams();
    final controller = WebViewController.fromPlatformCreationParams(params);
    await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await controller.setBackgroundColor(Colors.black);
    final platform = controller.platform;
    if (platform is AndroidWebViewController) {
      await platform.setMediaPlaybackRequiresUserGesture(false);
    }
    await controller.setNavigationDelegate(
      NavigationDelegate(
        // Taps on "Watch on YouTube" / channel links leave the embed:
        // send them to the YouTube app instead of navigating the dialog.
        onNavigationRequest: (request) {
          final uri = Uri.tryParse(request.url);
          final internal = request.url == 'about:blank' ||
              request.url.startsWith('data:') ||
              (uri != null &&
                  (uri.path.startsWith('/embed/') ||
                      uri.host == 'lifeos.com.tr'));
          if (internal || !request.isMainFrame) {
            return NavigationDecision.navigate;
          }
          unawaited(
            launchUrl(uri!, mode: LaunchMode.externalApplication)
                .catchError((_) => false),
          );
          return NavigationDecision.prevent;
        },
      ),
    );
    await controller.loadHtmlString(
      youtubeEmbedHtml(videoId),
      baseUrl: _embedOrigin,
    );
    return controller;
  }

  void _showFailure() {
    if (_failed) return;
    _disposePlayers();
    setState(() {
      _loading = false;
      _failed = true;
      _playing = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _retryFocus.context?.mounted == true) {
        _retryFocus.requestFocus();
      }
    });
  }

  Future<void> _togglePlayback() async {
    if (_loading || _failed) return;
    if (_webView != null) {
      await _webView!.runJavaScript(
        "document.querySelector('iframe').contentWindow.postMessage("
        "JSON.stringify({event:'command',func:'${_playing ? 'pauseVideo' : 'playVideo'}',args:[]}),'*')",
      );
    } else if (_mediaPlayer != null) {
      await _mediaPlayer!.playOrPause();
    }
    if (mounted) setState(() => _playing = !_playing);
  }

  Future<void> _openOnYouTube() async {
    final direct = widget.directTrailerRef?.trim();
    final url = direct != null && Uri.tryParse(direct)?.hasScheme == true
        ? direct
        : youtubeSearchTrailerUrl(
            widget.searchTitle,
            year: widget.searchYear,
            type: widget.channelType,
          );
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final size = computeExpandedTrailerSize(MediaQuery.sizeOf(context));
    final l10n = AppLocalizations.of(context)!;
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: SizedBox(
        width: size.width,
        height: size.height,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: ColoredBox(
            color: Colors.black,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (_webView != null && !_failed)
                  WebViewWidget(controller: _webView!)
                else if (_mediaController != null && !_failed)
                  Video(
                    controller: _mediaController!,
                    controls: NoVideoControls,
                    fill: Colors.black,
                    fit: BoxFit.contain,
                  ),
                if (_loading) const Center(child: CircularProgressIndicator()),
                if (_failed)
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.streamLoadFailed,
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 12,
                          children: [
                            ElevatedButton.icon(
                              focusNode: _retryFocus,
                              onPressed: _load,
                              icon: const Icon(Icons.refresh),
                              label: Text(l10n.retry),
                            ),
                            OutlinedButton.icon(
                              onPressed: _openOnYouTube,
                              icon: const Icon(Icons.open_in_new),
                              label: const Text('YouTube'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                // The embed brings its own controls; only TV remotes, which
                // can't reach inside the web page, need our toggle there.
                if (!_loading &&
                    !_failed &&
                    (_webView == null || PlatformHelper.isTV))
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: IconButton.filledTonal(
                      onPressed: _togglePlayback,
                      icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                    ),
                  ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: IconButton.filledTonal(
                    focusNode: _closeFocus,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
