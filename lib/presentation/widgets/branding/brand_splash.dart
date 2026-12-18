import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// One-shot animated brand splash, shown over the whole app on cold start
/// (Android, Android TV, Windows, Linux; pure Flutter).
///
/// Everything is drawn as vectors and gradients, so it is sharp at any
/// resolution (phone, 1080p TV, 4K monitor) and sized from the screen.
///
/// Sequence: a light streak ignites in the dark; the LifeOS mark draws
/// itself with a glowing head running along its outline; energy pulses run
/// down the circuit traces and the nodes ignite; the play button fills
/// with brand red and sends a shockwave out; the wordmark wipes in with a
/// light sweep, an underline opens and the tagline settles. Behind it a
/// slow aurora drifts and dust floats up as in a projector beam. Then it
/// fades away. The app loads underneath the whole time; a tap skips it.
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

  static const _fade = Duration(milliseconds: 550);

  @override
  void initState() {
    super.initState();
    _holdTimer = Timer(const Duration(milliseconds: 2900), _dismiss);
  }

  void _dismiss() {
    if (!mounted || !_visible) return;
    setState(() => _visible = false);
    _removeTimer = Timer(_fade + const Duration(milliseconds: 50), () {
      if (mounted) setState(() => _gone = true);
    });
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
          duration: _fade,
          curve: Curves.easeInOut,
          child: AnimatedScale(
            scale: _visible ? 1 : 1.06,
            duration: _fade,
            curve: Curves.easeInCubic,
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
  static const violet = Color(0xFF6A4CFF);

  // Intro: everything builds once. Ambient: short pulse loop. Drift: the
  // slow background motion (aurora, dust).
  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..forward();
  late final AnimationController _ambient = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat();
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  )..repeat();

  @override
  void dispose() {
    _intro.dispose();
    _ambient.dispose();
    _drift.dispose();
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
    // Proportional to the screen: same composition on a phone, a 1080p
    // TV and a 4K monitor (everything below is sized from markW).
    final markW = (size.shortestSide * 0.40).clamp(150.0, 900.0);
    return AnimatedBuilder(
      animation: Listenable.merge([_intro, _ambient, _drift]),
      builder: (context, _) {
        final t = _intro.value;
        final a = _ambient.value;
        final reveal = phase(t, 0.60, 0.86, Curves.easeInOutCubic);
        final rise = phase(t, 0.58, 0.88);
        final sweep = phase(t, 0.80, 1.0, Curves.easeInOut);
        final line = phase(t, 0.74, 0.96, Curves.easeInOutCubic);
        final sub = phase(t, 0.80, 1.0);
        // The whole lockup settles from slightly smaller.
        final settle = 0.94 + 0.06 * phase(t, 0.0, 0.9, Curves.easeOutQuart);
        return Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _BackdropPainter(
                t: t,
                drift: _drift.value,
                markCenterY: 0.5 - (markW * 0.26) / size.height,
              ),
            ),
            Center(
              child: Transform.scale(
                scale: settle,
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
                    SizedBox(height: markW * 0.13),
                    // Wordmark: wipes in left to right while rising, then a
                    // light sweep passes over it.
                    // (Opacity too: the glow would otherwise leave a faint
                    // box at the mask's edge before the wipe starts.)
                    Opacity(
                      opacity: phase(t, 0.60, 0.70),
                      child: Transform.translate(
                        offset: Offset(0, (1 - rise) * markW * 0.06),
                        child: ShaderMask(
                          blendMode: BlendMode.dstIn,
                          shaderCallback: (r) => LinearGradient(
                            colors: const [Colors.white, Colors.transparent],
                            stops: [
                              (reveal * 1.3 - 0.3).clamp(0.0, 1.0),
                              (reveal * 1.3).clamp(0.0, 1.0),
                            ],
                          ).createShader(r),
                          child: ShaderMask(
                            blendMode: BlendMode.srcATop,
                            shaderCallback: (r) => LinearGradient(
                              begin: const Alignment(-1, -0.4),
                              end: const Alignment(1, 0.4),
                              colors: [
                                Colors.transparent,
                                Colors.white.withValues(alpha: 0.7),
                                Colors.transparent,
                              ],
                              stops: [
                                (sweep * 1.6 - 0.45).clamp(0.0, 1.0),
                                (sweep * 1.6 - 0.3).clamp(0.0, 1.0),
                                (sweep * 1.6 - 0.15).clamp(0.0, 1.0),
                              ],
                            ).createShader(r),
                            child: Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  fontSize: markW * 0.21,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: markW * 0.004,
                                  height: 1.0,
                                  shadows: [
                                    Shadow(
                                      color: accent.withValues(alpha: 0.35),
                                      blurRadius: markW * 0.08,
                                    ),
                                  ],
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
                    ),
                    SizedBox(height: markW * 0.06),
                    // Hairline that opens from the middle.
                    Container(
                      width: markW * 0.9 * line,
                      height: math.max(1.0, markW * 0.004),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            accent.withValues(alpha: 0.9),
                            Colors.white.withValues(alpha: 0.9),
                            accent.withValues(alpha: 0.9),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: markW * 0.06),
                    Opacity(
                      opacity: sub,
                      child: Text(
                        'IPTV  •  MOVIES  •  SERIES  •  LIVE',
                        style: TextStyle(
                          color: const Color(0xFFC3C9D4),
                          fontSize: (markW * 0.058).clamp(11.0, 52.0),
                          fontWeight: FontWeight.w600,
                          // Wide spacing that tightens as it appears.
                          letterSpacing: markW * (0.008 + 0.014 * (1 - sub)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Signature at the bottom.
            Positioned(
              left: 0,
              right: 0,
              bottom: size.height * 0.06,
              child: Opacity(
                opacity: sub * 0.9,
                child: Text.rich(
                  TextSpan(
                    children: const [
                      TextSpan(
                        text: 'by ',
                        style: TextStyle(color: Color(0xFF7D8494)),
                      ),
                      TextSpan(
                        text: 'Erkan ÖZ',
                        style: TextStyle(color: Color(0xFFE3A1A3)),
                      ),
                    ],
                    style: TextStyle(
                      fontSize: (markW * 0.045).clamp(11.0, 38.0),
                      fontWeight: FontWeight.w600,
                      letterSpacing: markW * 0.006,
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Cinematic backdrop: deep near-black base, a slow red/violet aurora,
/// a spotlight behind the mark, dust rising through it, the ignition
/// streak at the start and a vignette.
class _BackdropPainter extends CustomPainter {
  _BackdropPainter({
    required this.t,
    required this.drift,
    required this.markCenterY,
  });

  final double t;
  final double drift;

  /// Vertical centre of the mark, as a fraction of the height.
  final double markCenterY;

  static const _accent = _BrandSplashContentState.accent;
  static const _violet = _BrandSplashContentState.violet;

  // Fixed dust field: x, start y, speed, size, twinkle phase.
  static final List<List<double>> _dust = () {
    final r = math.Random(7);
    return [
      for (var i = 0; i < 46; i++)
        [
          r.nextDouble(),
          r.nextDouble(),
          0.4 + r.nextDouble() * 0.8,
          0.5 + r.nextDouble() * 1.3,
          r.nextDouble(),
        ],
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final w = size.width;
    final h = size.height;
    final m = size.shortestSide;
    final center = Offset(w / 2, h * markCenterY);
    double ph(double a, double b, [Curve c = Curves.easeOutCubic]) =>
        _BrandSplashContentState.phase(t, a, b, c);

    // Base: near-black with a hint of blue at the top.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset(0, 0),
          Offset(0, h),
          const [Color(0xFF0C0E18), Color(0xFF06070B), Color(0xFF040508)],
          const [0, 0.6, 1],
        ),
    );

    final on = ph(0.05, 0.6);
    final angle = drift * math.pi * 2;

    void blob(Offset c, double r, Color color, double alpha) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = ui.Gradient.radial(
            c,
            r,
            [
              color.withValues(alpha: alpha),
              color.withValues(alpha: alpha * 0.35),
              color.withValues(alpha: 0),
            ],
            const [0, 0.45, 1],
          ),
      );
    }

    // Aurora: two large soft lights drifting around the mark.
    blob(
      center +
          Offset(math.cos(angle) * m * 0.22, math.sin(angle) * m * 0.10) -
          Offset(m * 0.18, 0),
      m * 0.85,
      _accent,
      0.16 * on,
    );
    blob(
      center +
          Offset(
            math.cos(angle + math.pi) * m * 0.20,
            math.sin(angle * 2) * m * 0.08,
          ) +
          Offset(m * 0.22, m * 0.05),
      m * 0.8,
      _violet,
      0.13 * on,
    );
    // Spotlight right behind the mark.
    blob(center, m * 0.42, const Color(0xFFFFE3E4), 0.06 * on);

    // Dust rising through the light.
    final dust = Paint();
    for (final d in _dust) {
      final y = (d[1] - drift * d[2] * 2) % 1.0;
      final x = d[0] + 0.015 * math.sin((drift * 3 + d[4]) * math.pi * 2);
      final p = Offset(x * w, y * h);
      final near = 1 - ((p - center).distance / (m * 0.9)).clamp(0.0, 1.0);
      final twinkle = 0.5 + 0.5 * math.sin((drift * 9 + d[4]) * math.pi * 2);
      final alpha = on * (0.08 + 0.35 * near) * (0.5 + 0.5 * twinkle);
      if (alpha < 0.01) continue;
      dust.color = Colors.white.withValues(alpha: alpha);
      canvas.drawCircle(p, d[3] * m / 900, dust);
    }

    // Ignition: a horizontal light streak flares and fades.
    final streak = ph(0.0, 0.22);
    final fade = 1 - ph(0.18, 0.42, Curves.easeIn);
    if (streak > 0 && fade > 0) {
      final half = w * 0.5 * streak;
      final thick = m * 0.006;
      final r = Rect.fromCenter(center: center, width: half * 2, height: thick);
      canvas.drawRect(
        r.inflate(thick * 6),
        Paint()
          ..shader = ui.Gradient.linear(
            Offset(center.dx - half, 0),
            Offset(center.dx + half, 0),
            [
              _accent.withValues(alpha: 0),
              _accent.withValues(alpha: 0.35 * fade),
              _accent.withValues(alpha: 0),
            ],
            const [0, 0.5, 1],
          )
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, thick * 4),
      );
      canvas.drawRect(
        r,
        Paint()
          ..shader = ui.Gradient.linear(
            Offset(center.dx - half, 0),
            Offset(center.dx + half, 0),
            [
              Colors.white.withValues(alpha: 0),
              Colors.white.withValues(alpha: 0.9 * fade),
              Colors.white.withValues(alpha: 0),
            ],
            const [0, 0.5, 1],
          ),
      );
    }

    // Vignette.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = ui.Gradient.radial(
          Offset(w / 2, h / 2),
          math.max(w, h) * 0.75,
          [Colors.transparent, Colors.black.withValues(alpha: 0.55)],
          const [0.45, 1],
        ),
    );
  }

  @override
  bool shouldRepaint(_BackdropPainter old) =>
      old.t != t || old.drift != drift || old.markCenterY != markCenterY;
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

  /// Point at fraction [f] along [path] (its first contour).
  static Offset? _at(Path path, double f) {
    for (final m in path.computeMetrics()) {
      return m.getTangentForOffset(m.length * f.clamp(0.0, 1.0))?.position;
    }
    return null;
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
  static const _tracePoints = [
    [Offset(52, 29), Offset(58, 19), Offset(66, 13)],
    [Offset(70, 39), Offset(80, 33), Offset(97, 23)],
    [Offset(86, 50), Offset(94, 50), Offset(102, 50)],
    [Offset(70, 61), Offset(82, 67), Offset(104, 74)],
    [Offset(53, 71), Offset(66, 82), Offset(84, 91)],
  ];
  static final _traces = [
    for (final pts in _tracePoints)
      () {
        final p = Path()..moveTo(pts[0].dx, pts[0].dy);
        for (final q in pts.skip(1)) {
          p.lineTo(q.dx, q.dy);
        }
        return p;
      }(),
  ];

  /// A bright head with a soft halo: the "pen" drawing the lines.
  static void _spark(Canvas canvas, Offset c, double alpha, double r) {
    if (alpha <= 0) return;
    canvas.drawCircle(
      c,
      r * 3,
      Paint()
        ..color = _accent.withValues(alpha: 0.45 * alpha)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 1.6),
    );
    canvas.drawCircle(
      c,
      r,
      Paint()..color = Colors.white.withValues(alpha: alpha),
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 120;
    canvas.save();
    canvas.scale(s);

    double ph(double a, double b, [Curve c = Curves.easeInOutCubic]) =>
        _BrandSplashContentState.phase(t, a, b, c);

    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 2.4
      ..color = Colors.white;
    final glow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 6
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.5)
      ..color = _accent.withValues(alpha: 0.30);

    // 1. Outlines draw themselves; a spark rides the tip.
    final fo = ph(0.10, 0.50);
    final fi = ph(0.22, 0.56);
    final outer = _trim(_outer, fo);
    final inner = _trim(_inner, fi);
    canvas.drawPath(outer, glow);
    canvas.drawPath(inner, glow);
    canvas.drawPath(outer, line);
    canvas.drawPath(inner, line);
    if (fo > 0 && fo < 1) _spark(canvas, _at(_outer, fo)!, 1, 1.8);
    if (fi > 0 && fi < 1) _spark(canvas, _at(_inner, fi)!, 0.9, 1.5);

    // 2. Traces shoot out one after another; the nodes ignite with a ring.
    for (var i = 0; i < _traces.length; i++) {
      final start = 0.40 + i * 0.045;
      final f = ph(start, start + 0.14);
      if (f <= 0) continue;
      final trace = _traces[i];
      final drawn = _trim(trace, f);
      canvas.drawPath(drawn, glow);
      canvas.drawPath(drawn, line);
      if (f < 1) _spark(canvas, _at(trace, f)!, 1, 1.4);

      final c = _tracePoints[i].last;
      final pop = ph(start + 0.12, start + 0.26, Curves.elasticOut);
      if (pop > 0) {
        // Ignition ring, once.
        final ring = ph(start + 0.12, start + 0.32, Curves.easeOut);
        if (ring < 1) {
          canvas.drawCircle(
            c,
            3.6 + ring * 9,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.2
              ..color = Colors.white.withValues(alpha: 0.6 * (1 - ring)),
          );
        }
        final pulse = 0.5 + 0.5 * math.sin((ambient + i / 5) * math.pi * 2);
        canvas.drawCircle(
          c,
          6 + 2 * pulse,
          Paint()
            ..color = _accent.withValues(alpha: 0.35 * pop)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.5),
        );
        canvas.drawCircle(c, 3.6 * pop, Paint()..color = Colors.white);
      }

      // Ambient: an energy pulse keeps running down each trace.
      final settled = ph(0.9, 1.0);
      if (settled > 0) {
        final k = (ambient * 1.0 + i * 0.23) % 1.0;
        final fade = math.sin(k * math.pi);
        _spark(canvas, _at(trace, k)!, 0.7 * fade * settled, 1.0);
      }
    }

    // 3. The play button fills with brand red and sends a shockwave out.
    final fill = ph(0.58, 0.74, Curves.easeOutBack);
    if (fill > 0) {
      final breathe = 1 + 0.04 * math.sin(ambient * math.pi * 2) * ph(0.9, 1);
      canvas.save();
      canvas.translate(49.7, 50);
      canvas.scale(fill.clamp(0.0, 1.2) * breathe);
      canvas.translate(-49.7, -50);
      canvas.drawPath(
        _play,
        Paint()
          ..color = _accent.withValues(alpha: 0.7)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );
      canvas.drawPath(
        _play,
        Paint()
          ..shader = ui.Gradient.linear(
            const Offset(41, 40),
            const Offset(58, 60),
            [const Color(0xFFFF7A7E), _accent, const Color(0xFFC6303A)],
            const [0, 0.55, 1],
          ),
      );
      canvas.restore();
    }
    final wave = ph(0.60, 0.95, Curves.easeOutCubic);
    if (wave > 0 && wave < 1) {
      canvas.drawCircle(
        const Offset(49.7, 50),
        8 + wave * 70,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5 * (1 - wave) + 0.3
          ..color = _accent.withValues(alpha: 0.55 * (1 - wave))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2),
      );
    }

    // 4. Broadcast waves ripple out from the top-right node.
    final waves = ph(0.66, 0.88);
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
              alpha: appear * (0.6 + 0.4 * (1 - ripple)),
            ),
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter old) => old.t != t || old.ambient != ambient;
}
