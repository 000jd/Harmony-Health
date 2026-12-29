import 'package:flutter/material.dart';

enum MapVariant { split, map, detail }

class MapMarkerData {
  const MapMarkerData({
    required this.dx,
    required this.dy,
    required this.hospitalIndex,
    this.selected = false,
  });

  final double dx;
  final double dy;
  final int hospitalIndex;
  final bool selected;
}

class MapBackground extends StatelessWidget {
  const MapBackground({
    super.key,
    this.variant = MapVariant.split,
    this.faded = false,
    this.onMarkerTap,
    this.selectedHospitalIndex,
  });

  final MapVariant variant;
  final bool faded;
  final ValueChanged<int>? onMarkerTap;
  final int? selectedHospitalIndex;

  static const _splitMarkers = [
    MapMarkerData(dx: 0.3, dy: 0.25, hospitalIndex: 1),
    MapMarkerData(dx: 0.54, dy: 0.265, hospitalIndex: 2),
    MapMarkerData(dx: 0.7, dy: 0.225, hospitalIndex: 3),
    MapMarkerData(dx: 0.42, dy: 0.36, hospitalIndex: 0),
    MapMarkerData(dx: 0.62, dy: 0.38, hospitalIndex: 1),
    MapMarkerData(dx: 0.27, dy: 0.41, hospitalIndex: 2),
    MapMarkerData(dx: 0.8, dy: 0.415, hospitalIndex: 0),
  ];

  static const _mapMarkers = [
    MapMarkerData(dx: 0.22, dy: 0.515, hospitalIndex: 1),
    MapMarkerData(dx: 0.385, dy: 0.59, hospitalIndex: 2),
    MapMarkerData(dx: 0.57, dy: 0.555, hospitalIndex: 3),
    MapMarkerData(dx: 0.735, dy: 0.52, hospitalIndex: 4),
    MapMarkerData(dx: 0.5, dy: 0.7, hospitalIndex: 0, selected: true),
    MapMarkerData(dx: 0.675, dy: 0.66, hospitalIndex: 2),
  ];

  static const _detailMarkers = [
    MapMarkerData(dx: 0.2, dy: 0.73, hospitalIndex: 1),
    MapMarkerData(dx: 0.38, dy: 0.755, hospitalIndex: 2),
    MapMarkerData(dx: 0.5, dy: 0.815, hospitalIndex: 0),
    MapMarkerData(dx: 0.64, dy: 0.865, hospitalIndex: 3),
    MapMarkerData(dx: 0.79, dy: 0.745, hospitalIndex: 4),
  ];

  @override
  Widget build(BuildContext context) {
    final markers = switch (variant) {
      MapVariant.split => _splitMarkers,
      MapVariant.map => _mapMarkers,
      MapVariant.detail => [
        for (final marker in _detailMarkers)
          MapMarkerData(
            dx: marker.dx,
            dy: marker.dy,
            hospitalIndex: marker.hospitalIndex,
            selected: marker.hospitalIndex == (selectedHospitalIndex ?? 0),
          ),
      ],
    };
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        return ClipRect(
          child: Stack(
            children: [
              const Positioned.fill(child: CustomPaint(painter: _MapPainter())),
              if (faded)
                Positioned.fill(
                  child: ColoredBox(
                    color: Colors.white.withValues(alpha: 0.38),
                  ),
                ),
              for (final marker in markers)
                Positioned(
                  left: marker.dx * w - 24,
                  top: marker.dy * h - 24,
                  width: 48,
                  height: 48,
                  child: Semantics(
                    button: onMarkerTap != null,
                    label:
                        '${marker.selected ? 'Selected ' : ''}Hospital map marker ${marker.hospitalIndex + 1}',
                    child: Center(
                      child: MapMarker(
                        selected: marker.selected,
                        onTap: onMarkerTap == null
                            ? null
                            : () => onMarkerTap!(marker.hospitalIndex),
                      ),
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

class MapMarker extends StatefulWidget {
  const MapMarker({super.key, this.selected = false, this.onTap});

  final bool selected;
  final VoidCallback? onTap;

  @override
  State<MapMarker> createState() => _MapMarkerState();
}

class _MapMarkerState extends State<MapMarker>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
    );
    if (widget.selected) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant MapMarker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.selected && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maxHalo = widget.selected ? 46.0 : 22.0;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: SizedBox(
        width: maxHalo,
        height: maxHalo,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            if (widget.selected)
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final t = _controller.value;
                  return Container(
                    width: 26 + 22 * t,
                    height: 26 + 22 * t,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(
                        0xFFF26A31,
                      ).withValues(alpha: 0.34 * (1 - t)),
                    ),
                  );
                },
              ),
            if (widget.selected)
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFF26A31).withValues(alpha: 0.2),
                ),
              ),
            Container(
              width: widget.selected ? 25 : 19,
              height: widget.selected ? 25 : 19,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: widget.selected
                    ? const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFFF8A4F), Color(0xFFEB5A27)],
                      )
                    : null,
                color: widget.selected ? null : const Color(0xFFFEFEFD),
                border: Border.all(
                  color: widget.selected
                      ? Colors.white
                      : const Color(0xFFD7D5D0),
                  width: widget.selected ? 2.4 : 1.4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.selected
                        ? const Color(0x66EE5D28)
                        : const Color(0x260E0E12),
                    blurRadius: widget.selected ? 14 : 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Container(
                width: widget.selected ? 7.5 : 5.5,
                height: widget.selected ? 7.5 : 5.5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.selected
                      ? Colors.white
                      : const Color(0xFF77777C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter();

  static const _blockPalette = [
    Color(0xFFE8E6E0),
    Color(0xFFEAE8E3),
    Color(0xFFE5E3DD),
    Color(0xFFECEAE5),
    Color(0xFFE6E4DE),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final sx = w / 390.0;
    final sy = h / 844.0;

    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFF9F8F5),
    );

    canvas.save();
    canvas.translate(w * 0.5, h * 0.5);
    canvas.rotate(-0.25);
    canvas.translate(-w * 0.5, -h * 0.5);

    const colWidth = 74.0;
    const rowHeight = 60.0;
    for (var row = -6; row < 24; row++) {
      for (var col = -8; col < 18; col++) {
        final x = (-180 + col * colWidth) * sx;
        final y = (-140 + row * rowHeight) * sy;
        final seed = (row * 31 + col * 17) & 0x7fffffff;
        final paletteIndex = seed % _blockPalette.length;
        final bw = (colWidth - 11 - (seed % 5)) * sx;
        final bh = (rowHeight - 11 - (seed % 4)) * sy;
        final rect = Rect.fromLTWH(x, y, bw, bh);
        final rrect = RRect.fromRectAndRadius(rect, Radius.circular(7 * sx));
        canvas.drawRRect(rrect, Paint()..color = _blockPalette[paletteIndex]);

        if (seed % 3 == 0) {
          final inner = Rect.fromLTWH(
            x + rect.width * 0.14,
            y + rect.height * 0.18,
            rect.width * 0.46,
            rect.height * 0.34,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(inner, Radius.circular(3 * sx)),
            Paint()..color = const Color(0xFFDFDCD5),
          );
        }
        if (seed % 4 == 1) {
          final inner = Rect.fromLTWH(
            x + rect.width * 0.56,
            y + rect.height * 0.46,
            rect.width * 0.3,
            rect.height * 0.36,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(inner, Radius.circular(3 * sx)),
            Paint()..color = const Color(0xFFE0DDD7),
          );
        }
      }
    }
    canvas.restore();

    final park = Path()
      ..moveTo(-20 * sx, 142 * sy)
      ..lineTo(110 * sx, 128 * sy)
      ..cubicTo(158 * sx, 122 * sy, 196 * sx, 144 * sy, 210 * sx, 192 * sy)
      ..cubicTo(224 * sx, 242 * sy, 198 * sx, 292 * sy, 166 * sx, 336 * sy)
      ..cubicTo(142 * sx, 372 * sy, 128 * sx, 420 * sy, 74 * sx, 432 * sy)
      ..lineTo(-20 * sx, 444 * sy)
      ..close();
    canvas.drawPath(
      park,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9 * sx
        ..strokeJoin = StrokeJoin.round
        ..color = const Color(0xFFFCFBF9),
    );
    canvas.drawPath(
      park,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE4E8DE), Color(0xFFDCE3D8)],
        ).createShader(Rect.fromLTWH(0, 120 * sy, 230 * sx, 330 * sy)),
    );

    final meadow = Path()
      ..moveTo(-10 * sx, 360 * sy)
      ..cubicTo(50 * sx, 338 * sy, 118 * sx, 346 * sy, 142 * sx, 386 * sy)
      ..cubicTo(116 * sx, 418 * sy, 42 * sx, 434 * sy, -10 * sx, 436 * sy)
      ..close();
    canvas.drawPath(meadow, Paint()..color = const Color(0xFFDAE2D1));

    final lake = Path()
      ..moveTo(58 * sx, 288 * sy)
      ..cubicTo(86 * sx, 262 * sy, 132 * sx, 268 * sy, 142 * sx, 294 * sy)
      ..cubicTo(150 * sx, 318 * sy, 118 * sx, 340 * sy, 88 * sx, 336 * sy)
      ..cubicTo(64 * sx, 332 * sy, 42 * sx, 306 * sy, 58 * sx, 288 * sy)
      ..close();
    canvas.drawPath(lake, Paint()..color = const Color(0xFFCEDAD6));
    canvas.drawPath(
      lake,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2 * sx
        ..color = const Color(0xFFBCCBC6),
    );

    final pathPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7 * sx
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFF4F5F1);
    final parkPathA = Path()
      ..moveTo(-10 * sx, 196 * sy)
      ..cubicTo(60 * sx, 176 * sy, 128 * sx, 190 * sy, 188 * sx, 168 * sy);
    final parkPathB = Path()
      ..moveTo(30 * sx, 360 * sy)
      ..cubicTo(74 * sx, 300 * sy, 122 * sx, 278 * sy, 188 * sx, 246 * sy);
    final parkPathC = Path()
      ..moveTo(142 * sx, 154 * sy)
      ..cubicTo(132 * sx, 220 * sy, 156 * sx, 282 * sy, 126 * sx, 354 * sy);
    canvas.drawPath(parkPathA, pathPaint);
    canvas.drawPath(parkPathB, pathPaint);
    canvas.drawPath(parkPathC, pathPaint);

    final topPark = Path()
      ..moveTo(-20 * sx, 34 * sy)
      ..lineTo(70 * sx, 18 * sy)
      ..cubicTo(104 * sx, 16 * sy, 122 * sx, 42 * sy, 108 * sx, 72 * sy)
      ..cubicTo(92 * sx, 102 * sy, 40 * sx, 112 * sy, -20 * sx, 106 * sy)
      ..close();
    canvas.drawPath(topPark, Paint()..color = const Color(0xFFE6E9E1));

    final lowerGreen = Path()
      ..moveTo(268 * sx, 742 * sy)
      ..cubicTo(306 * sx, 706 * sy, 362 * sx, 718 * sy, 412 * sx, 688 * sy)
      ..lineTo(412 * sx, 860 * sy)
      ..lineTo(226 * sx, 860 * sy)
      ..cubicTo(230 * sx, 808 * sy, 242 * sx, 766 * sy, 268 * sx, 742 * sy)
      ..close();
    canvas.drawPath(lowerGreen, Paint()..color = const Color(0xFFE4E8DE));

    void road(Path path, double outer, double inner) {
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = outer * sx
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = const Color(0xFFDDDBD5),
      );
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = inner * sx
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = const Color(0xFFFDFCFA),
      );
    }

    final expy = Path()
      ..moveTo(-30 * sx, 346 * sy)
      ..cubicTo(70 * sx, 302 * sy, 156 * sx, 334 * sy, 228 * sx, 396 * sy)
      ..cubicTo(300 * sx, 456 * sy, 348 * sx, 486 * sy, 424 * sx, 504 * sy);
    road(expy, 17, 12.5);

    final flatbush = Path()
      ..moveTo(318 * sx, -30 * sy)
      ..cubicTo(292 * sx, 170 * sy, 252 * sx, 348 * sy, 214 * sx, 536 * sy)
      ..cubicTo(180 * sx, 698 * sy, 154 * sx, 808 * sy, 146 * sx, 882 * sy);
    road(flatbush, 14, 10);

    final bedford = Path()
      ..moveTo(352 * sx, -30 * sy)
      ..cubicTo(344 * sx, 180 * sy, 326 * sx, 398 * sy, 308 * sx, 596 * sy)
      ..cubicTo(294 * sx, 720 * sy, 292 * sx, 812 * sy, 296 * sx, 882 * sy);
    road(bedford, 11, 7.5);

    final parkside = Path()
      ..moveTo(-30 * sx, 494 * sy)
      ..cubicTo(90 * sx, 516 * sy, 212 * sx, 546 * sy, 330 * sx, 592 * sy)
      ..cubicTo(368 * sx, 606 * sy, 400 * sx, 620 * sy, 424 * sx, 632 * sy);
    road(parkside, 13, 9);

    final clarkson = Path()
      ..moveTo(-30 * sx, 606 * sy)
      ..cubicTo(86 * sx, 610 * sy, 196 * sx, 636 * sy, 304 * sx, 674 * sy)
      ..cubicTo(344 * sx, 688 * sy, 388 * sx, 700 * sy, 424 * sx, 700 * sy);
    road(clarkson, 10, 6.8);

    final empire = Path()
      ..moveTo(-30 * sx, 246 * sy)
      ..cubicTo(72 * sx, 222 * sy, 176 * sx, 234 * sy, 262 * sx, 278 * sy)
      ..cubicTo(318 * sx, 306 * sy, 364 * sx, 332 * sy, 424 * sx, 348 * sy);
    road(empire, 10, 6.8);

    final ocean = Path()
      ..moveTo(398 * sx, 316 * sy)
      ..cubicTo(364 * sx, 452 * sy, 338 * sx, 632 * sy, 354 * sx, 862 * sy);
    road(ocean, 11, 7.5);

    final linden = Path()
      ..moveTo(-30 * sx, 712 * sy)
      ..cubicTo(86 * sx, 704 * sy, 188 * sx, 722 * sy, 280 * sx, 752 * sy)
      ..cubicTo(332 * sx, 768 * sy, 384 * sx, 770 * sy, 424 * sx, 764 * sy);
    road(linden, 9, 6.2);

    const labelAngleH = -0.25;
    const labelAngleV = 1.32;

    void label(
      String text,
      double x,
      double y, {
      double size = 8.2,
      double angle = 0,
      Color color = const Color(0xFF9E9B95),
      FontWeight weight = FontWeight.w500,
      double letterSpacing = 0.1,
    }) {
      final tp = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: size * sx,
            fontWeight: weight,
            color: color,
            letterSpacing: letterSpacing,
            height: 1.1,
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
      )..layout();
      canvas.save();
      canvas.translate(x * sx, y * sy);
      canvas.rotate(angle);
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
    }

    label(
      'Prospect Park',
      50,
      210,
      size: 11.5,
      color: const Color(0xFF7E8776),
      weight: FontWeight.w700,
    );
    label('Prospect Park', 142, 232, size: 8.2, color: const Color(0xFF8A9282));
    label('Boat House', 52, 228, size: 7.2, color: const Color(0xFF8D9586));
    label(
      'Lefferts Historic House',
      104,
      318,
      size: 7.4,
      color: const Color(0xFF8D9586),
    );
    label('Duck Island', 108, 354, size: 7.2, color: const Color(0xFF8D9586));
    label(
      'Brooklyn Botanic Garden',
      62,
      408,
      size: 7.2,
      color: const Color(0xFF8D9586),
    );

    label(
      'Empire Blvd',
      150,
      246,
      size: 8,
      angle: labelAngleH,
      color: const Color(0xFF8F8C87),
    );
    label(
      'Empire Blvd',
      80,
      640,
      size: 7.6,
      angle: labelAngleH,
      color: const Color(0xFF9E9B95),
    );
    label('Sterling St', 286, 152, size: 7.8, angle: labelAngleH);
    label('Maple St', 297, 196, size: 7.8, angle: labelAngleH);
    label('Midwood St', 302, 238, size: 7.8, angle: labelAngleH);
    label('Fenimore St', 309, 285, size: 7.8, angle: labelAngleH);
    label('Hawthorne St', 309, 330, size: 7.8, angle: labelAngleH);
    label('Fenimore St', 203, 478, size: 7.8, angle: labelAngleH);
    label('Hawthorne St', 170, 560, size: 7.8, angle: labelAngleH);
    label(
      'Parkside Ave',
      180,
      566,
      size: 8.2,
      angle: labelAngleH,
      color: const Color(0xFF888681),
    );
    label(
      'Lefferts Ave',
      150,
      654,
      size: 8.4,
      angle: labelAngleH,
      color: const Color(0xFF888681),
    );
    label(
      'Clarkson Ave',
      110,
      618,
      size: 8,
      angle: labelAngleH,
      color: const Color(0xFF8F8C87),
    );
    label(
      'Linden Blvd',
      146,
      730,
      size: 8,
      angle: labelAngleH,
      color: const Color(0xFF8F8C87),
    );
    label('Rugby Rd', 232, 704, size: 7.4, angle: labelAngleH);
    label('Argyle Rd', 226, 600, size: 7.4, angle: labelAngleH);
    label('Regent Pl', 96, 470, size: 7.2, angle: labelAngleH);
    label(
      'Bedford Ave',
      338,
      172,
      size: 8.2,
      angle: labelAngleV,
      color: const Color(0xFF8F8C87),
    );
    label(
      'Bedford Ave',
      325,
      470,
      size: 8,
      angle: labelAngleV,
      color: const Color(0xFF96938D),
    );
    label('Rogers Ave', 286, 360, size: 7.6, angle: labelAngleV);
    label('Rogers Ave', 258, 690, size: 7.6, angle: labelAngleV);
    label('Nostrand Ave', 316, 300, size: 7.6, angle: labelAngleV);
    label('Nostrand Ave', 292, 630, size: 7.6, angle: labelAngleV);
    label(
      'Flatbush Ave',
      274,
      200,
      size: 8.4,
      angle: labelAngleV,
      color: const Color(0xFF8B8984),
    );
    label(
      'Flatbush Ave',
      200,
      620,
      size: 8.2,
      angle: labelAngleV,
      color: const Color(0xFF8B8984),
    );
    label('Ocean Ave', 358, 580, size: 8, angle: 1.42);
    label('New York Ave', 360, 410, size: 7.2, angle: labelAngleV);
    label('Westminster Rd', 245, 758, size: 7.2, angle: labelAngleH);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
