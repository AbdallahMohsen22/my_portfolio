import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Fixed backdrop: a faint dot grid whose dots light up around the pointer,
/// plus a soft accent glow that follows it.
///
/// Repaints are driven straight from [pointer], so moving the mouse never
/// rebuilds the widget tree.
class BackgroundLayer extends StatelessWidget {
  const BackgroundLayer({super.key, required this.pointer});

  final ValueNotifier<Offset?> pointer;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _GridPainter(pointer),
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  _GridPainter(this.pointer) : super(repaint: pointer);

  final ValueNotifier<Offset?> pointer;

  static const double _gap = 28;
  static const double _radius = 240;

  @override
  void paint(Canvas canvas, Size size) {
    final base = <Offset>[];
    for (double y = _gap / 2; y < size.height; y += _gap) {
      for (double x = _gap / 2; x < size.width; x += _gap) {
        base.add(Offset(x, y));
      }
    }
    canvas.drawPoints(
      ui.PointMode.points,
      base,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.055)
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );

    final p = pointer.value;
    if (p == null) return;

    canvas.drawCircle(
      p,
      520,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.07),
            AppColors.accent.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: p, radius: 520)),
    );

    final lit = Paint()..strokeCap = StrokeCap.round;
    final startX = ((p.dx - _radius) / _gap).floor() * _gap + _gap / 2;
    final startY = ((p.dy - _radius) / _gap).floor() * _gap + _gap / 2;
    for (double y = startY; y < p.dy + _radius; y += _gap) {
      for (double x = startX; x < p.dx + _radius; x += _gap) {
        final d = (Offset(x, y) - p).distance;
        if (d > _radius) continue;
        final t = 1 - d / _radius;
        lit
          ..color = AppColors.accent.withValues(alpha: 0.55 * t * t)
          ..strokeWidth = 1.6 + 1.2 * t;
        canvas.drawPoints(ui.PointMode.points, [Offset(x, y)], lit);
      }
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}
