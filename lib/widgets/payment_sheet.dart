import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

Future<bool?> showPaymentSheet(
  BuildContext context, {
  required double amount,
  required String title,
  String? subtitle,
  String actionLabel = 'Confirm & pay',
}) {
  return showAppSheet<bool>(
    context: context,
    builder: (_) => _PaymentSheet(
      amount: amount,
      title: title,
      subtitle: subtitle,
      actionLabel: actionLabel,
    ),
  );
}

class _PaymentSheet extends StatefulWidget {
  const _PaymentSheet({
    required this.amount,
    required this.title,
    required this.actionLabel,
    this.subtitle,
  });

  final double amount;
  final String title;
  final String? subtitle;
  final String actionLabel;

  @override
  State<_PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<_PaymentSheet> {
  int _selected = 0;
  bool _processing = false;

  static const _methods = [
    (
      'Visa',
      '•••• 4821',
      'Expires 08/27',
      Icons.credit_card_rounded,
      Color(0xFF2D5BB8),
    ),
    (
      'Mastercard',
      '•••• 9042',
      'Expires 11/26',
      Icons.credit_card_rounded,
      Color(0xFFD8572A),
    ),
    (
      'Harmony Wallet',
      '\$1,240.00',
      'Instant balance',
      Icons.account_balance_wallet_rounded,
      AppColors.ink,
    ),
  ];

  Future<void> _pay() async {
    if (_processing) return;
    setState(() => _processing = true);
    await Future<void>.delayed(const Duration(milliseconds: 850));
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return AppSheetFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const SoftIconBadge(
                icon: Icons.lock_rounded,
                background: Color(0xFFFFE5D5),
                color: AppColors.accentDeep,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Secure payment',
                      style: appText(
                        size: 11,
                        weight: FontWeight.w600,
                        color: AppColors.accentDeep,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.title,
                      style: appText(
                        size: 16,
                        weight: FontWeight.w700,
                        letterSpacing: -0.25,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                money(widget.amount),
                style: appText(
                  size: 20,
                  weight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          if (widget.subtitle != null) ...[
            const SizedBox(height: 10),
            Text(
              widget.subtitle!,
              style: appText(
                size: 11.5,
                weight: FontWeight.w500,
                color: AppColors.muted,
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: 18),
          Text(
            'Payment method',
            style: appText(size: 12, weight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < _methods.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _MethodTile(
              title: _methods[i].$1,
              detail: '${_methods[i].$2}  ·  ${_methods[i].$3}',
              icon: _methods[i].$4,
              iconColor: _methods[i].$5,
              selected: _selected == i,
              onTap: _processing ? null : () => setState(() => _selected = i),
            ),
          ],
          const SizedBox(height: 18),
          AppPrimaryButton(
            label: _processing ? 'Processing payment…' : widget.actionLabel,
            icon: _processing ? null : Icons.lock_rounded,
            height: 52,
            onTap: _processing ? null : _pay,
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'Protected by 256-bit encryption · Cancel anytime',
              style: appText(
                size: 10.2,
                weight: FontWeight.w500,
                color: AppColors.mutedLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MethodTile extends StatelessWidget {
  const _MethodTile({
    required this.title,
    required this.detail,
    required this.icon,
    required this.iconColor,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String detail;
  final IconData icon;
  final Color iconColor;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: title,
      scale: 0.985,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFF7F2) : const Color(0xFFF8F8F6),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.accentSoft : const Color(0xFFEFEFEC),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          children: [
            SoftIconBadge(
              icon: icon,
              size: 38,
              iconSize: 18,
              background: Colors.white,
              color: iconColor,
              radius: 12,
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: appText(size: 12.5, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    detail,
                    style: appText(
                      size: 10.5,
                      weight: FontWeight.w500,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.ink : Colors.transparent,
                border: Border.all(
                  color: selected ? AppColors.ink : const Color(0xFFC8C8C5),
                  width: 1.5,
                ),
              ),
              alignment: Alignment.center,
              child: selected
                  ? const Icon(
                      Icons.check_rounded,
                      size: 12,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
