import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/app_models.dart';
import '../theme/app_theme.dart';

class ECardFace extends StatelessWidget {
  const ECardFace({
    super.key,
    required this.item,
    this.width,
    this.height,
    this.scale = 1.0,
    this.radius = 24,
  });

  final ECardItem item;
  final double? width;
  final double? height;
  final double scale;
  final double radius;

  bool get _isLight =>
      item.style == ECardStyle.sage || item.style == ECardStyle.champagne;

  @override
  Widget build(BuildContext context) {
    final foreground = _isLight ? const Color(0xFF17221C) : Colors.white;
    final avatarSize = 38.0 * scale;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: _ECardPainter(style: item.style)),
            Positioned(
              top: 16 * scale,
              right: 18 * scale,
              child: Text(
                item.number,
                style: appText(
                  size: 15.5 * scale,
                  weight: FontWeight.w600,
                  color: foreground.withValues(alpha: 0.96),
                  letterSpacing: 0.25 * scale,
                  height: 1.1,
                ),
              ),
            ),
            Positioned(
              left: 18 * scale,
              right: 18 * scale,
              bottom: 16 * scale,
              child: Row(
                children: [
                  Container(
                    width: avatarSize,
                    height: avatarSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: foreground.withValues(alpha: 0.84),
                        width: 1.6,
                      ),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/avatar_willie.jpg'),
                        fit: BoxFit.cover,
                        alignment: Alignment(0, -0.4),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.16),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10 * scale),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.holder,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: appText(
                            size: 12 * scale,
                            weight: FontWeight.w600,
                            color: foreground,
                            height: 1.2,
                          ),
                        ),
                        SizedBox(height: 2 * scale),
                        Text(
                          item.tier,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: appText(
                            size: 10 * scale,
                            weight: FontWeight.w500,
                            color: foreground.withValues(alpha: 0.78),
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ECardPainter extends CustomPainter {
  const _ECardPainter({required this.style});

  final ECardStyle style;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final rect = Offset.zero & size;
    final colors = switch (style) {
      ECardStyle.sunset => const [
        Color(0xFFF8B58D),
        Color(0xFFF16E3A),
        Color(0xFFE35026),
        Color(0xFFD59482),
      ],
      ECardStyle.graphite => const [
        Color(0xFF595C63),
        Color(0xFF2C2E33),
        Color(0xFF17181B),
        Color(0xFF101114),
      ],
      ECardStyle.sage => const [
        Color(0xFFD3DDCB),
        Color(0xFF92A891),
        Color(0xFF627B6A),
        Color(0xFF40574D),
      ],
      ECardStyle.champagne => const [
        Color(0xFFF5EAD8),
        Color(0xFFD9C1A0),
        Color(0xFFB18F62),
        Color(0xFF8C693F),
      ],
    };

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
          stops: const [0.0, 0.3, 0.64, 1.0],
        ).createShader(rect),
    );

    final glowCenter = Offset(w * 0.12, h * 0.06);
    canvas.drawCircle(
      glowCenter,
      w * 0.62,
      Paint()
        ..shader = RadialGradient(
          colors: [
            (style == ECardStyle.sunset
                    ? const Color(0xFFFFD0AE)
                    : const Color(0xFFFFFFFF))
                .withValues(alpha: style == ECardStyle.sunset ? 0.72 : 0.26),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: glowCenter, radius: w * 0.62)),
    );

    final ringCenter = Offset(w * 0.24, h * 0.3);
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.09
      ..color = Colors.white.withValues(alpha: 0.22)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.006);
    canvas.drawArc(
      Rect.fromCircle(center: ringCenter, radius: w * 0.28),
      -math.pi * 0.9,
      math.pi * 1.15,
      false,
      ringPaint,
    );

    final sweep = Path()
      ..moveTo(-w * 0.05, h * 0.94)
      ..cubicTo(w * 0.16, h * 0.62, w * 0.36, h * 0.86, w * 0.52, h * 0.58)
      ..cubicTo(w * 0.68, h * 0.3, w * 0.86, h * 0.36, w * 1.08, h * 0.06);
    canvas.drawPath(
      sweep,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.2
        ..strokeCap = StrokeCap.round
        ..color = Colors.white.withValues(alpha: 0.13)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.025),
    );

    final lowerWave = Path()
      ..moveTo(-w * 0.08, h * 0.8)
      ..cubicTo(w * 0.22, h * 0.54, w * 0.44, h * 0.95, w * 0.7, h * 0.66)
      ..cubicTo(w * 0.86, h * 0.48, w * 0.98, h * 0.5, w * 1.08, h * 0.34);
    canvas.drawPath(
      lowerWave,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.16
        ..strokeCap = StrokeCap.round
        ..color =
            (style == ECardStyle.sunset
                    ? const Color(0xFF8C2310)
                    : Colors.black)
                .withValues(alpha: 0.22)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.035),
    );

    final topLine = Path()
      ..moveTo(w * 0.46, -h * 0.05)
      ..cubicTo(w * 0.6, h * 0.16, w * 0.78, h * 0.12, w * 1.04, h * 0.34);
    canvas.drawPath(
      topLine,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.05
        ..strokeCap = StrokeCap.round
        ..color = Colors.white.withValues(alpha: 0.18)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.015),
    );

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.12),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.12),
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _ECardPainter oldDelegate) =>
      oldDelegate.style != style;
}
