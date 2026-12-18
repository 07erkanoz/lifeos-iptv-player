import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:lifeostv/core/platform_helper.dart';

/// One-shot animated brand splash, shown over the whole app on cold start
/// (Android, Windows, Linux; pure Flutter).
///
/// The LifeOS mark is drawn as vectors, so it is sharp at any size and can
/// be animated: the outer and inner play shapes draw themselves, circuit
/// traces run out to their nodes, which light up, the play button fills
/// with the brand red and pulses, the broadcast waves ripple, and the
/// wordmark rises with a light sweep. Then it fades away. The app loads
/// underneath the whole time; a tap skips it.
///
/// On Android TV the animation is skipped (final frame at once) and the
/// hold is short — the OS showed its own banner and the box is weak.
class BrandSplash extends StatefulWidget {
  const BrandSplash({super.key});

  @override
  State<BrandSplash> createState() => _BrandSplashState();
}

class _BrandSplashState extends State<BrandSplash> {
  bool _visible = true;
  bool _gone = false;
  Timer? _holdTimer;
  Timer? _removeTimer;

  static const _fade = Duration(milliseconds: 500);

  @override
  void initState() {
    super.initState();
    final hold = PlatformHelper.isTV ? 600 : 2500;
    _holdTimer = Timer(Duration(milliseconds: hold), _dismiss);
  }

  void _dismiss() {
    if (!mounted || !_visible) return;
    setState(() => _visible = false);
    _removeTimer = Timer(
      PlatformHelper.anim(_fade) + const Duration(milliseconds: 50),
      () {
        if (mounted) setState(() => _gone = true);
      },
    );
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _removeTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_gone) return const SizedBox.shrink();
    return IgnorePointer(
      ignoring: !_visible,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _dismiss,
        child: AnimatedOpacity(
          opacity: _visible ? 1 : 0,
          duration: PlatformHelper.anim(_fade),
          curve: Curves.easeInOut,
          child: AnimatedScale(
            scale: _visible ? 1 : 1.04,
            duration: PlatformHelper.anim(_fade),
            curve: Curves.easeIn,
            child: const BrandSplashContent(),
          ),
        ),
      ),
    );
  }
}

/// The animated splash artwork (also usable on its own, e.g. in tests).
class BrandSplashContent extends StatefulWidget {
  const BrandSplashContent({super.key});

  @override
  State<BrandSplashContent> createState() => _BrandSplashContentState();
}

class _BrandSplashContentState extends State<BrandSplashContent>
    with TickerProviderStateMixin {
  static const accent = Color(0xFFE5484D);

  // Intro: everything builds once. Ambient: slow glow/pulse loop after.
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: PlatformHelper.anim(const Duration(milliseconds: 2100)),
  )..forward();
  late final AnimationController _ambient = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  @override
  void initState() {
    super.initState();
    if (!PlatformHelper.isTV) _ambient.repeat();
  }

  @override
  void dispose() {
    _intro.dispose();
    _ambient.dispose();
    super.dispose();
  }

  /// [t] mapped into the [from]..[to] window of the intro, eased.
  static double phase(
    double t,
    double from,
    double to, [
    Curve curve = Curves.easeOutCubic,
  ]) {
    if (t <= from) return 0;
    if (t >= to) return 1;
    return curve.transform((t - from) / (to - from));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final markW = (size.shortestSide * 0.42).clamp(150.0, 380.0);
    return AnimatedBuilder(
      animation: Listenable.merge([_intro, _ambient]),
      builder: (context, _) {
        final t = _intro.value;
        final a = _ambient.value;
        final words = phase(t, 0.55, 0.85);
        final sub = phase(t, 0.72, 0.95);
        final sweep = phase(t, 0.68, 1.0, Curves.easeInOut);
        return DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF151B2B), Color(0xFF07080D)],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Breathing red glow behind the mark.
              Center(
                child: Transform.translate(
                  offset: Offset(0, -markW * 0.12),
                  child: Opacity(
                    opacity:
                        phase(t, 0.15, 0.7) *
                        (0.75 + 0.25 * math.sin(a * math.pi * 2)),
                    child: Container(
                      width: markW * 2.6,
                      height: markW * 2.6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            accent.withValues(alpha: 0.20),
                            accent.withValues(alpha: 0.05),
                            Colors.transparent,
                          ],
                          stops: const [0, 0.45, 1],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: markW,
                      height: markW * _MarkPainter.aspect,
                      child: CustomPaint(
                        painter: _MarkPainter(t: t, ambient: a),
                      ),
                    ),
                    SizedBox(height: markW * 0.12),
                    // Wordmark: rises, tightens its spacing, then a light
                    // sweep passes over it.
                    Opacity(
                      opacity: words,
                      child: Transform.translate(
                        offset: Offset(0, (1 - words) * markW * 0.08),
                        child: ShaderMask(
                          blendMode: BlendMode.srcATop,
                          shaderCallback: (r) => LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Colors.transparent,
                              Colors.white.withValues(alpha: 0.55),
                              Colors.transparent,
                            ],
                            stops: [
                              (sweep * 1.6 - 0.45).clamp(0.0, 1.0),
                              (sweep * 1.6 - 0.3).clamp(0.0, 1.0),
                              (sweep * 1.6 - 0.15).clamp(0.0, 1.0),
                            ],
                          ).createShader(r),
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontSize: markW * 0.2,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5 + (1 - words) * 10,
                                height: 1.0,
                              ),
                              children: const [
                                TextSpan(
                                  text: 'LifeOS ',
                                  style: TextStyle(color: Colors.white),
                                ),
                                TextSpan(
                                  text: 'Tv',
                                  style: TextStyle(color: accent),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: markW * 0.06),
                    Opacity(
                      opacity: sub,
                      child: Text(
                        'IPTV  •  Movies  •  Series  •  Live',
                        style: TextStyle(
                          color: const Color(0xFFB6BECA),
                          fontSize: (markW * 0.06).clamp(11.0, 20.0),
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Signature at the bottom.
              Positioned(
                left: 0,
                right: 0,
                bottom: size.height * 0.06,
                child: Opacity(
                  opacity: sub,
                  child: Text.rich(
                    TextSpan(
                      children: const [
                        TextSpan(
                          text: 'by ',
                          style: TextStyle(color: Color(0xFF788090)),
                        ),
                        TextSpan(
                          text: 'Erkan ÖZ',
                          style: TextStyle(color: Color(0xFFD69698)),
                        ),
                      ],
                      style: TextStyle(
                        fontSize: (markW * 0.05).clamp(11.0, 16.0),
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.8,
                      ),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// The LifeOS mark in a 120 × 100 design box: a rounded play shape, an
/// inner one, a solid play button, circuit traces to five nodes and
/// broadcast waves.
class _MarkPainter extends CustomPainter {
  _MarkPainter({required this.t, required this.ambient});

  final double t;
  final double ambient;

  static const aspect = 100 / 120;
  static const _accent = _BrandSplashContentState.accent;

  static Path _roundedTriangle(List<Offset> p, double r) {
    final path = Path();
    for (var i = 0; i < p.length; i++) {
      final prev = p[(i - 1 + p.length) % p.length];
      final cur = p[i];
      final next = p[(i + 1) % p.length];
      final a = cur + _unit(prev - cur) * r;
      final b = cur + _unit(next - cur) * r;
      if (i == 0) {
        path.moveTo(a.dx, a.dy);
      } else {
        path.lineTo(a.dx, a.dy);
      }
      path.quadraticBezierTo(cur.dx, cur.dy, b.dx, b.dy);
    }
    path.close();
    return path;
  }

  static Offset _unit(Offset o) => o / o.distance;

  /// Part of [path] from its start up to fraction [f] of its length.
  static Path _trim(Path path, double f) {
    final out = Path();
    if (f <= 0) return out;
    for (final m in path.computeMetrics()) {
      out.addPath(m.extractPath(0, m.length * f.clamp(0.0, 1.0)), Offset.zero);
    }
    return out;
  }

  static final _outer = _roundedTriangle(const [
    Offset(16, 10),
    Offset(16, 90),
    Offset(86, 50),
  ], 13);
  static final _inner = _roundedTriangle(const [
    Offset(31, 30),
    Offset(31, 70),
    Offset(66, 50),
  ], 7);
  static final _play = _roundedTriangle(const [
    Offset(41, 40),
    Offset(41, 60),
    Offset(58, 50),
  ], 3);

  // Circuit traces: from the outer shape out to a node, with an elbow.
  static const _traces = [
    [Offset(52, 29), Offset(58, 19), Offset(66, 13)],
    [Offset(70, 39), Offset(80, 33), Offset(97, 23)],
    [Offset(86, 50), Offset(94, 50), Offset(102, 50)],
    [Offset(70, 61), Offset(82, 67), Offset(104, 74)],
    [Offset(53, 71), Offset(66, 82), Offset(84, 91)],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 120;
    canvas.save();
    canvas.scale(s);

    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 2.4
      ..color = Colors.white;
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 5
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3)
      ..color = Colors.white.withValues(alpha: 0.18);

    double ph(double a, double b, [Curve c = Curves.easeInOutCubic]) =>
        _BrandSplashContentState.phase(t, a, b, c);

    // 1. Shapes draw themselves.
    final outer = _trim(_outer, ph(0.0, 0.42));
    final inner = _trim(_inner, ph(0.12, 0.48));
    canvas.drawPath(outer, glow);
    canvas.drawPath(outer, line);
    canvas.drawPath(inner, line);

    // 2. Traces run out one after another; their nodes pop in.
    for (var i = 0; i < _traces.length; i++) {
      final start = 0.34 + i * 0.05;
      final f = ph(start, start + 0.2);
      if (f <= 0) continue;
      final pts = _traces[i];
      final trace = Path()..moveTo(pts[0].dx, pts[0].dy);
      for (final p in pts.skip(1)) {
        trace.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(_trim(trace, f), line);
      final pop = ph(start + 0.16, start + 0.3, Curves.elasticOut);
      if (pop > 0) {
        final c = pts.last;
        final pulse = 0.5 + 0.5 * math.sin((ambient + i / 5) * math.pi * 2);
        canvas.drawCircle(
          c,
          5.5 + 1.5 * pulse,
          Paint()
            ..color = _accent.withValues(alpha: 0.25 * pop)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
        );
        canvas.drawCircle(c, 3.6 * pop, Paint()..color = Colors.white);
      }
    }

    // 3. The play button fills with brand red and breathes.
    final fill = ph(0.5, 0.72);
    if (fill > 0) {
      final breathe = 1 + 0.04 * math.sin(ambient * math.pi * 2) * fill;
      canvas.save();
      canvas.translate(49.7, 50);
      canvas.scale(fill.clamp(0.0, 1.0) * breathe);
      canvas.translate(-49.7, -50);
      canvas.drawPath(
        _play,
        Paint()
          ..color = _accent.withValues(alpha: 0.55)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      canvas.drawPath(
        _play,
        Paint()
          ..shader = ui.Gradient.linear(
            const Offset(41, 40),
            const Offset(58, 60),
            [const Color(0xFFFF6B6F), _accent],
          ),
      );
      canvas.restore();
    }

    // 4. Broadcast waves ripple out from the top-right node.
    final waves = ph(0.62, 0.85);
    if (waves > 0) {
      const center = Offset(97, 23);
      for (var k = 0; k < 2; k++) {
        final r = 7.0 + k * 5.5;
        final appear = ((waves - k * 0.3) / 0.7).clamp(0.0, 1.0);
        if (appear <= 0) continue;
        final ripple = (ambient + k * 0.25) % 1.0;
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: r),
          -math.pi * 0.75,
          math.pi * 0.5,
          false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round
            ..strokeWidth = 2.2
            ..color = Colors.white.withValues(
              alpha: appear * (0.65 + 0.35 * (1 - ripple)),
            ),
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.t != t || old.ambient != ambient;
}
