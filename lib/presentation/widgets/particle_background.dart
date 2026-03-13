// presentation/widgets/particle_background.dart

import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class ParticleBackground extends StatefulWidget {
  const ParticleBackground({super.key});
  @override State<ParticleBackground> createState() => _State();
}

class _State extends State<ParticleBackground> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late List<_P> _pts;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _pts = List.generate(60, (_) => _P(_rng));
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 22))..repeat();
    _ctrl.addListener(() => setState(() {}));
  }

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _Painter(_pts, _ctrl.value),
    child: const SizedBox.expand(),
  );
}

class _P {
  double x, y, spd, sz, op, angle;
  _P(Random r)
    : x = r.nextDouble(), y = r.nextDouble(),
      spd = 0.012 + r.nextDouble() * 0.025,
      sz  = 1.0 + r.nextDouble() * 2.5,
      op  = 0.06 + r.nextDouble() * 0.22,
      angle = r.nextDouble() * 2 * pi;
}

class _Painter extends CustomPainter {
  final List<_P> pts;
  final double t;
  _Painter(this.pts, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final p in pts) {
      final dy = (p.y - t * p.spd) % 1.0;
      final dx = (p.x + sin(t * 2 * pi + p.angle) * 0.012) % 1.0;
      paint.color = AppColors.teal.withOpacity(p.op);
      canvas.drawCircle(Offset(dx * size.width, dy * size.height), p.sz, paint);
    }
  }

  @override bool shouldRepaint(_Painter o) => true;
}
