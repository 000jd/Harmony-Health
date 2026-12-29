import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/payment_sheet.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  final Set<String> _paid = {};

  double get _remainingTotal => AppData.premiums
      .where((premium) => !_paid.contains(premium.id))
      .fold(0, (sum, premium) => sum + premium.amount);

  int get _remainingCount =>
      AppData.premiums.where((premium) => !_paid.contains(premium.id)).length;

  Future<void> _pay(List<PremiumItem> items) async {
    if (items.isEmpty) return;
    final total = items.fold<double>(0, (sum, item) => sum + item.amount);
    final paid = await showPaymentSheet(
      context,
      amount: total,
      title: items.length == 1 ? 'Premium payment' : 'Pay upcoming premiums',
      subtitle: items.length == 1
          ? '${items.first.plan} · Due ${items.first.dueDate}'
          : '${items.length} premiums · Due July 25 – September 25, 2025',
      actionLabel: 'Pay ${money(total)}',
    );
    if (paid == true && mounted) {
      setState(() {
        _paid.addAll(items.map((item) => item.id));
      });
      showAppSnack(
        context,
        items.length == 1
            ? 'Premium paid · ${items.first.plan}'
            : 'All ${items.length} premiums paid successfully',
        icon: Icons.check_circle_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final remaining = AppData.premiums
        .where((premium) => !_paid.contains(premium.id))
        .toList();
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTopBar(
                title: 'Upcoming Premiums',
                subtitle: 'Harmony Premium PPO',
                onBack: () => navigateBack(context),
              ),
              const SizedBox(height: 22),
              _TotalDueCard(total: _remainingTotal, count: _remainingCount),
              const SizedBox(height: 24),
              SectionHeader(
                title: _remainingCount == 0
                    ? 'All caught up'
                    : 'Payment schedule',
              ),
              const SizedBox(height: 12),
              for (final premium in AppData.premiums) ...[
                _PremiumTile(
                  premium: premium,
                  paid: _paid.contains(premium.id),
                  onTap: _paid.contains(premium.id)
                      ? null
                      : () => _pay([premium]),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 12),
              if (remaining.isNotEmpty)
                AppPrimaryButton(
                  label: 'Pay ${money(_remainingTotal)}',
                  icon: Icons.lock_rounded,
                  onTap: () => _pay(remaining),
                )
              else
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF5EE),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFD6EBDD)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.verified_rounded,
                        color: AppColors.success,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Your coverage is active through September 2025.',
                          style: appText(
                            size: 11.8,
                            weight: FontWeight.w600,
                            color: const Color(0xFF2C6C4E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TotalDueCard extends StatelessWidget {
  const _TotalDueCard({required this.total, required this.count});

  final double total;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 166,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2B2B30), Color(0xFF1B1B1F)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.22),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -55,
            top: -80,
            child: Container(
              width: 200,
              height: 200,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFFF57B45), Color(0x00F57B45)],
                  stops: [0.0, 0.72],
                ),
              ),
            ),
          ),
          Positioned(
            right: 34,
            top: 28,
            child: Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.16),
                  width: 9,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 19, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count == 0 ? 'Total due' : 'Total due now',
                  style: appText(
                    size: 11.5,
                    weight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.62),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  money(total),
                  style: appText(
                    size: 28,
                    weight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.7,
                    height: 1.15,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                      count == 0
                          ? Icons.check_circle_rounded
                          : Icons.event_rounded,
                      size: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        count == 0
                            ? 'No payments due right now'
                            : 'Due in 27 days · Next payment July 25',
                        style: appText(
                          size: 10.8,
                          weight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.72),
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12),
                        ),
                      ),
                      child: Text(
                        '$count premium${count == 1 ? '' : 's'}',
                        style: appText(
                          size: 9.8,
                          weight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PremiumTile extends StatelessWidget {
  const _PremiumTile({
    required this.premium,
    required this.paid,
    required this.onTap,
  });

  final PremiumItem premium;
  final bool paid;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: '${premium.plan} due ${premium.dueDate}',
      scale: 0.988,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFEFEFD),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFEFEFEC)),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.045),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            SoftIconBadge(
              icon: paid ? Icons.check_rounded : Icons.receipt_long_rounded,
              size: 46,
              iconSize: 20,
              background: paid
                  ? const Color(0xFFE7F3EC)
                  : const Color(0xFFFFE8DA),
              color: paid ? AppColors.success : AppColors.accentDeep,
              radius: 16,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    premium.plan,
                    style: appText(
                      size: 13,
                      weight: FontWeight.w700,
                      letterSpacing: -0.15,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    premium.coverage,
                    style: appText(
                      size: 10.3,
                      weight: FontWeight.w500,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_rounded,
                        size: 10.5,
                        color: AppColors.mutedLight,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Due ${premium.dueDate}',
                        style: appText(
                          size: 10.3,
                          weight: FontWeight.w500,
                          color: const Color(0xFF77777C),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  money(premium.amount),
                  style: appText(
                    size: 13.5,
                    weight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 7),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: paid
                        ? const Color(0xFFEAF5EE)
                        : const Color(0xFFF3F3F0),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    paid ? 'Paid' : 'Pay now',
                    style: appText(
                      size: 9.8,
                      weight: FontWeight.w600,
                      color: paid ? AppColors.success : AppColors.inkSoft,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StatementsScreen extends StatelessWidget {
  const StatementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTopBar(
                title: 'Statements',
                subtitle: 'Download your premium statements',
                onBack: () => navigateBack(context),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEADF),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFFFDAC7)),
                ),
                child: Row(
                  children: [
                    const SoftIconBadge(
                      icon: Icons.folder_copy_rounded,
                      background: Colors.white,
                      color: AppColors.accentDeep,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '2025 premium statements',
                            style: appText(size: 13, weight: FontWeight.w700),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Official PDF records for reimbursement and tax filing.',
                            style: appText(
                              size: 10.5,
                              weight: FontWeight.w500,
                              color: const Color(0xFF8C5A43),
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SectionHeader(
                title: 'Available statements',
                actionLabel: '${AppData.statements.length} files',
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < AppData.statements.length; i++) ...[
                _StatementTile(
                  title: AppData.statements[i],
                  index: i,
                  onDownload: () => showAppSnack(
                    context,
                    'Downloaded ${AppData.statements[i]}',
                    icon: Icons.download_done_rounded,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatementTile extends StatelessWidget {
  const _StatementTile({
    required this.title,
    required this.index,
    required this.onDownload,
  });

  final String title;
  final int index;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFEFD),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEFEFEC)),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          SoftIconBadge(
            icon: Icons.picture_as_pdf_rounded,
            size: 44,
            iconSize: 20,
            background: const Color(0xFFFFE7DC),
            color: AppColors.accentDeep,
            radius: 14,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: appText(
                    size: 12.5,
                    weight: FontWeight.w700,
                    letterSpacing: -0.1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'PDF · ${184 + index * 6} KB · Issued ${_issueMonth(index)}',
                  style: appText(
                    size: 10.3,
                    weight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          CircleIconButton(
            icon: Icons.download_rounded,
            size: 40,
            iconSize: 18,
            background: const Color(0xFFF6F6F3),
            borderColor: const Color(0xFFEBEBE7),
            semanticLabel: 'Download $title',
            onTap: onDownload,
          ),
        ],
      ),
    );
  }

  String _issueMonth(int index) {
    const months = ['Jul 01', 'Jun 01', 'May 01', 'Apr 01'];
    return '${months[index]}, 2025';
  }
}

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  double _balance = 1240.00;
  double _selected = 100;
  bool _autoTopUp = false;

  static const _amounts = [50.0, 100.0, 250.0, 500.0];

  Future<void> _addFunds() async {
    final paid = await showPaymentSheet(
      context,
      amount: _selected,
      title: 'Wallet top-up',
      subtitle: 'Funds are added instantly to your Harmony Wallet.',
      actionLabel: 'Add ${money(_selected)}',
    );
    if (paid == true && mounted) {
      setState(() => _balance += _selected);
      showAppSnack(
        context,
        'Wallet topped up by ${money(_selected)}',
        icon: Icons.account_balance_wallet_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTopBar(
                title: 'Top Up',
                subtitle: 'Add funds to your Harmony Wallet',
                onBack: () => navigateBack(context),
              ),
              const SizedBox(height: 22),
              Container(
                height: 168,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFF8A274),
                      Color(0xFFEE6838),
                      Color(0xFFBC3B1A),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE65A28).withValues(alpha: 0.28),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    Positioned(
                      right: -46,
                      top: -62,
                      child: Container(
                        width: 190,
                        height: 190,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.18),
                            width: 26,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 34,
                      bottom: -50,
                      child: Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Harmony Wallet',
                                style: appText(
                                  size: 12.5,
                                  weight: FontWeight.w600,
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Available',
                                  style: appText(
                                    size: 9.8,
                                    weight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            money(_balance),
                            style: appText(
                              size: 30,
                              weight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.7,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Use instantly for premiums, consultations and pharmacy.',
                            style: appText(
                              size: 10.3,
                              weight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 26),
              const SectionHeader(title: 'Choose amount'),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < _amounts.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(
                      child: _AmountChip(
                        amount: _amounts[i],
                        selected: _selected == _amounts[i],
                        onTap: () => setState(() => _selected = _amounts[i]),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEFEFD),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFEFEFEC)),
                ),
                child: Row(
                  children: [
                    const SoftIconBadge(
                      icon: Icons.autorenew_rounded,
                      size: 42,
                      iconSize: 19,
                      background: Color(0xFFF2F2EF),
                      color: AppColors.inkSoft,
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Auto top-up',
                            style: appText(size: 12.8, weight: FontWeight.w700),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Add \$100 when balance falls below \$150',
                            style: appText(
                              size: 10.3,
                              weight: FontWeight.w500,
                              color: AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _autoTopUp,
                      activeThumbColor: Colors.white,
                      activeTrackColor: AppColors.accent,
                      inactiveThumbColor: Colors.white,
                      inactiveTrackColor: const Color(0xFFDADAD7),
                      trackOutlineColor: const WidgetStatePropertyAll(
                        Colors.transparent,
                      ),
                      onChanged: (value) {
                        setState(() => _autoTopUp = value);
                        showAppSnack(
                          context,
                          value
                              ? 'Auto top-up enabled'
                              : 'Auto top-up disabled',
                          icon: Icons.autorenew_rounded,
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              AppPrimaryButton(
                label: 'Add ${money(_selected)} to wallet',
                icon: Icons.add_rounded,
                onTap: _addFunds,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AmountChip extends StatelessWidget {
  const _AmountChip({
    required this.amount,
    required this.selected,
    required this.onTap,
  });

  final double amount;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: 'Add ${money(amount)}',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 52,
        decoration: BoxDecoration(
          color: selected ? AppColors.darkPill : const Color(0xFFFEFEFD),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.darkPill : const Color(0xFFEBEBE8),
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.ink.withValues(alpha: 0.18),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ]
              : null,
        ),
        alignment: Alignment.center,
        child: Text(
          '\$${amount.toInt()}',
          style: appText(
            size: 13,
            weight: FontWeight.w700,
            color: selected ? Colors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}
