import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

void navigateBack(BuildContext context, {String fallback = '/'}) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
  } else {
    navigator.pushReplacementNamed(fallback);
  }
}

class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.iconSize = 19,
    this.background = const Color(0xF2FFFFFF),
    this.iconColor = AppColors.ink,
    this.borderColor = Colors.white,
    this.semanticLabel,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final double iconSize;
  final Color background;
  final Color iconColor;
  final Color borderColor;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background,
          shape: BoxShape.circle,
          border: Border.all(color: borderColor, width: 1.2),
          boxShadow: AppColors.shadowPill,
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: iconSize, color: iconColor),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.label,
    this.background = AppColors.chipBg,
    this.foreground = AppColors.chipText,
    this.fontSize = 10,
    this.height = 22,
  });

  final String label;
  final Color background;
  final Color foreground;
  final double fontSize;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(height / 2),
      ),
      child: Align(
        alignment: Alignment.center,
        widthFactor: 1,
        child: Text(
          label,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.visible,
          style: appText(
            size: fontSize,
            weight: FontWeight.w600,
            color: foreground,
            height: 1.1,
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: appText(
            size: 18,
            weight: FontWeight.w700,
            letterSpacing: -0.25,
          ),
        ),
        const Spacer(),
        if (actionLabel != null)
          if (onAction != null)
            Pressable(
              onTap: onAction,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      actionLabel!,
                      style: appText(
                        size: 11.5,
                        weight: FontWeight.w600,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 16,
                      color: AppColors.muted,
                    ),
                  ],
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
              child: Text(
                actionLabel!,
                style: appText(
                  size: 11.5,
                  weight: FontWeight.w600,
                  color: AppColors.muted,
                ),
              ),
            ),
      ],
    );
  }
}

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.subtitle,
    this.onBack,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleIconButton(
          icon: Icons.arrow_back_rounded,
          semanticLabel: 'Back',
          onTap: onBack ?? () => navigateBack(context),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: appText(
                  size: 20,
                  weight: FontWeight.w700,
                  letterSpacing: -0.4,
                  height: 1.15,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 3),
                Text(
                  subtitle!,
                  style: appText(
                    size: 11.5,
                    weight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.height = 52,
    this.background = AppColors.darkPill,
    this.expanded = true,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final double height;
  final Color background;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final button = Pressable(
      onTap: onTap,
      semanticLabel: label,
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(height / 2),
          boxShadow: [
            BoxShadow(
              color: background.withValues(alpha: 0.22),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 17),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: appText(
                size: 13,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
    if (!expanded) return button;
    return SizedBox(width: double.infinity, child: button);
  }
}

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const items = [
    (Icons.home_rounded, 'Home'),
    (Icons.folder_rounded, 'Claims'),
    (Icons.card_giftcard_rounded, 'Rewards'),
    (Icons.grid_view_rounded, 'More'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFA),
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.9)),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _NavItem(
                    icon: items[i].$1,
                    label: items[i].$2,
                    active: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.ink : const Color(0xFFA5A5AA);
    return Pressable(
      onTap: onTap,
      semanticLabel: '$label tab',
      scale: 0.94,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 36,
            height: 30,
            child: Icon(icon, size: active ? 23 : 22, color: color),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: appText(
              size: 10.5,
              weight: active ? FontWeight.w700 : FontWeight.w500,
              color: active ? AppColors.ink : const Color(0xFFA9A9AE),
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class ReceiptIllustration extends StatelessWidget {
  const ReceiptIllustration({super.key, this.width = 82, this.height = 98});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(painter: _ReceiptPainter()),
    );
  }
}

class _ReceiptPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(0.1);
    canvas.translate(-size.width / 2, -size.height / 2);

    final w = size.width;
    final h = size.height;
    final paperRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.08, 0, w * 0.8, h * 0.94),
      Radius.circular(w * 0.2),
    );

    canvas.drawRRect(
      paperRect.shift(const Offset(0, 4)),
      Paint()
        ..color = const Color(0x162A2A2C)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    final paperPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFDFDFB), Color(0xFFE6E6E2)],
      ).createShader(paperRect.outerRect);
    canvas.drawRRect(paperRect, paperPaint);

    final linePaint = Paint()
      ..color = const Color(0xFFBEBEBA)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    final left = w * 0.27;
    canvas.drawLine(
      Offset(left, h * 0.2),
      Offset(w * 0.66, h * 0.2),
      linePaint,
    );
    canvas.drawLine(
      Offset(left, h * 0.33),
      Offset(w * 0.55, h * 0.33),
      linePaint,
    );
    canvas.drawLine(
      Offset(left, h * 0.46),
      Offset(w * 0.63, h * 0.46),
      linePaint,
    );
    canvas.drawLine(
      Offset(left, h * 0.59),
      Offset(w * 0.48, h * 0.59),
      linePaint,
    );

    final curl = Path()
      ..moveTo(w * 0.58, h * 0.82)
      ..quadraticBezierTo(w * 0.7, h * 0.76, w * 0.88, h * 0.78)
      ..lineTo(w * 0.88, h * 0.94)
      ..quadraticBezierTo(w * 0.72, h * 0.9, w * 0.58, h * 0.94)
      ..close();
    canvas.drawPath(curl, Paint()..color = const Color(0xFFCFCFCA));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CheckedBullet extends StatelessWidget {
  const CheckedBullet({
    super.key,
    required this.text,
    this.highlight,
    this.fontSize = 11.2,
  });

  final String text;
  final String? highlight;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 15,
          height: 15,
          margin: const EdgeInsets.only(top: 1),
          decoration: const BoxDecoration(
            color: AppColors.ink,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.check_rounded, size: 10, color: Colors.white),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: appText(
                size: fontSize,
                weight: FontWeight.w500,
                color: AppColors.inkSoft,
                height: 1.35,
              ),
              children: [
                TextSpan(text: text),
                if (highlight != null)
                  TextSpan(
                    text: highlight,
                    style: appText(
                      size: fontSize,
                      weight: FontWeight.w400,
                      color: AppColors.muted,
                      height: 1.35,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class AppSheetFrame extends StatelessWidget {
  const AppSheetFrame({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(22, 10, 22, 24),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: padding,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD9D9D6),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 18),
            child,
          ],
        ),
      ),
    );
  }
}

Future<T?> showAppSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    barrierColor: const Color(0x66121216),
    builder: (sheetContext) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
        ),
        child: builder(sheetContext),
      );
    },
  );
}

void showAppSnack(BuildContext context, String message, {IconData? icon}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(22, 0, 22, 18),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        duration: const Duration(milliseconds: 2400),
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Text(
                message,
                style: appText(
                  size: 12,
                  weight: FontWeight.w500,
                  color: Colors.white,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
}

class SoftIconBadge extends StatelessWidget {
  const SoftIconBadge({
    super.key,
    required this.icon,
    this.size = 42,
    this.iconSize = 19,
    this.background = const Color(0xFFF3F3F0),
    this.color = AppColors.ink,
    this.radius,
  });

  final IconData icon;
  final double size;
  final double iconSize;
  final Color background;
  final Color color;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(
          radius ?? math.min(15, size * 0.36),
        ),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: color),
    );
  }
}
