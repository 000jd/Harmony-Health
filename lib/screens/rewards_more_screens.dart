import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

String formatPoints(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write(',');
    }
  }
  return buffer.toString();
}

class _RewardItem {
  const _RewardItem({
    required this.id,
    required this.title,
    required this.cost,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final String id;
  final String title;
  final int cost;
  final IconData icon;
  final Color background;
  final Color foreground;
}

class RewardsPage extends StatefulWidget {
  const RewardsPage({super.key});

  @override
  State<RewardsPage> createState() => _RewardsPageState();
}

class _RewardsPageState extends State<RewardsPage> {
  int _points = 2480;
  final Set<String> _redeemed = {};

  static const _items = [
    _RewardItem(
      id: 'wellness-kit',
      title: 'Harmony Wellness Kit',
      cost: 1200,
      icon: Icons.spa_rounded,
      background: Color(0xFFFFE5D4),
      foreground: Color(0xFFB95324),
    ),
    _RewardItem(
      id: 'gym-pass',
      title: 'Gym Day Pass',
      cost: 900,
      icon: Icons.fitness_center_rounded,
      background: Color(0xFFDCE9F1),
      foreground: Color(0xFF2E5F7C),
    ),
    _RewardItem(
      id: 'pharmacy-voucher',
      title: 'Pharmacy Voucher',
      cost: 600,
      icon: Icons.local_pharmacy_rounded,
      background: Color(0xFFE2ECE1),
      foreground: Color(0xFF3C6D4F),
    ),
    _RewardItem(
      id: 'meditation-plus',
      title: 'Meditation Plus',
      cost: 400,
      icon: Icons.self_improvement_rounded,
      background: Color(0xFFF4E2E0),
      foreground: Color(0xFF934641),
    ),
  ];

  void _redeem(_RewardItem item) {
    setState(() {
      _points -= item.cost;
      _redeemed.add(item.id);
    });
    showAppSnack(
      context,
      '${item.title} redeemed · Details sent by email',
      icon: Icons.redeem_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.bg,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rewards',
                          style: appText(
                            size: 28,
                            weight: FontWeight.w700,
                            letterSpacing: -0.65,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Healthy habits, thoughtful perks.',
                          style: appText(
                            size: 12,
                            weight: FontWeight.w500,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CircleIconButton(
                    icon: Icons.history_rounded,
                    semanticLabel: 'Rewards history',
                    onTap: () => showAppSnack(
                      context,
                      _redeemed.isEmpty
                          ? 'No rewards redeemed yet'
                          : '${_redeemed.length} reward${_redeemed.length == 1 ? '' : 's'} redeemed this year',
                      icon: Icons.history_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              _RewardsHero(points: _points),
              const SizedBox(height: 24),
              SectionHeader(
                title: 'Redeem points',
                actionLabel: '${formatPoints(_points)} pts available',
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final cardWidth = (constraints.maxWidth - 10) / 2;
                  return Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final item in _items)
                        SizedBox(
                          width: cardWidth,
                          child: _RewardCard(
                            item: item,
                            redeemed: _redeemed.contains(item.id),
                            affordable: _points >= item.cost,
                            onRedeem: () => _redeem(item),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              const SectionHeader(title: 'Your member perks'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEFEFD),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFEFEFEC)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.ink.withValues(alpha: 0.04),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    _PerkRow(
                      icon: Icons.video_call_rounded,
                      title: 'Priority teleconsult booking',
                      subtitle: 'Same-day appointments with specialists',
                    ),
                    Divider(height: 1),
                    _PerkRow(
                      icon: Icons.monitor_heart_rounded,
                      title: 'Annual preventive health check',
                      subtitle: 'Covered at 100% with no copay',
                    ),
                    Divider(height: 1),
                    _PerkRow(
                      icon: Icons.family_restroom_rounded,
                      title: 'Family coverage discount',
                      subtitle: 'Save 15% when adding dependents',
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

class _RewardsHero extends StatelessWidget {
  const _RewardsHero({required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    const progress = 0.6;
    return Container(
      height: 178,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2D2D32), Color(0xFF1A1A1E)],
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
            right: -58,
            top: -74,
            child: Container(
              width: 210,
              height: 210,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFFF27C46), Color(0x00F27C46)],
                  stops: [0.0, 0.72],
                ),
              ),
            ),
          ),
          Positioned(
            right: 28,
            top: 28,
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.16),
                  width: 8,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Harmony Rewards',
                      style: appText(
                        size: 11.5,
                        weight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.64),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3B58C).withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFF3B58C).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.workspace_premium_rounded,
                            size: 12,
                            color: Color(0xFFF6BE99),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Gold Member',
                            style: appText(
                              size: 9.6,
                              weight: FontWeight.w600,
                              color: const Color(0xFFF8C8A8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatPoints(points),
                      style: appText(
                        size: 30,
                        weight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.7,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Text(
                        'points available',
                        style: appText(
                          size: 11,
                          weight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.62),
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SizedBox(
                    height: 6,
                    child: Stack(
                      children: [
                        Container(color: Colors.white.withValues(alpha: 0.14)),
                        FractionallySizedBox(
                          widthFactor: progress,
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFFFA86B), Color(0xFFF16B32)],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      'Gold',
                      style: appText(
                        size: 9.8,
                        weight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '320 points to Platinum',
                      style: appText(
                        size: 9.8,
                        weight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.55),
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

class _RewardCard extends StatelessWidget {
  const _RewardCard({
    required this.item,
    required this.redeemed,
    required this.affordable,
    required this.onRedeem,
  });

  final _RewardItem item;
  final bool redeemed;
  final bool affordable;
  final VoidCallback onRedeem;

  @override
  Widget build(BuildContext context) {
    final canRedeem = affordable && !redeemed;
    final String label;
    if (redeemed) {
      label = 'Redeemed';
    } else if (affordable) {
      label = 'Redeem';
    } else {
      label = 'Not enough points';
    }
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFEFEFD),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEFEFEC)),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SoftIconBadge(
            icon: item.icon,
            size: 42,
            iconSize: 19,
            background: item.background,
            color: item.foreground,
            radius: 14,
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: appText(
              size: 12.6,
              weight: FontWeight.w700,
              letterSpacing: -0.15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${item.cost} points',
            style: appText(
              size: 10.5,
              weight: FontWeight.w500,
              color: AppColors.muted,
            ),
          ),
          const SizedBox(height: 12),
          Pressable(
            onTap: canRedeem ? onRedeem : null,
            semanticLabel: redeemed
                ? '${item.title} redeemed'
                : affordable
                ? 'Redeem ${item.title}'
                : '${item.title} not enough points',
            child: Container(
              height: 36,
              width: double.infinity,
              decoration: BoxDecoration(
                color: redeemed
                    ? const Color(0xFFE8F4ED)
                    : canRedeem
                    ? AppColors.darkPill
                    : const Color(0xFFF1F1EE),
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                style: appText(
                  size: 10.8,
                  weight: FontWeight.w600,
                  color: redeemed
                      ? AppColors.success
                      : canRedeem
                      ? Colors.white
                      : AppColors.muted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PerkRow extends StatelessWidget {
  const _PerkRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          SoftIconBadge(
            icon: icon,
            size: 40,
            iconSize: 18,
            background: const Color(0xFFFFEADF),
            color: AppColors.accentDeep,
            radius: 13,
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: appText(size: 12.2, weight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: appText(
                    size: 10.3,
                    weight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  bool _notifications = true;

  void _showInfoSheet({
    required String title,
    required String subtitle,
    required List<(String, String)> rows,
    String? footnote,
  }) {
    showAppSheet<void>(
      context: context,
      builder: (sheetContext) {
        return AppSheetFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: appText(
                  size: 17,
                  weight: FontWeight.w700,
                  letterSpacing: -0.25,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: appText(
                  size: 11.2,
                  weight: FontWeight.w500,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    for (var i = 0; i < rows.length; i++) ...[
                      if (i > 0)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 11),
                          child: Divider(height: 1),
                        ),
                      Row(
                        children: [
                          SizedBox(
                            width: 112,
                            child: Text(
                              rows[i].$1,
                              style: appText(
                                size: 11,
                                weight: FontWeight.w500,
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              rows[i].$2,
                              textAlign: TextAlign.right,
                              style: appText(
                                size: 11.4,
                                weight: FontWeight.w600,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (footnote != null) ...[
                const SizedBox(height: 13),
                Text(
                  footnote,
                  style: appText(
                    size: 10.3,
                    weight: FontWeight.w500,
                    color: AppColors.muted,
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _showHelpSheet() {
    showAppSheet<void>(
      context: context,
      builder: (sheetContext) {
        void contact(String message, IconData icon) {
          Navigator.of(sheetContext).pop();
          Future<void>.delayed(const Duration(milliseconds: 200), () {
            if (!mounted) return;
            showAppSnack(context, message, icon: icon);
          });
        }

        return AppSheetFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Help & Support',
                style: appText(
                  size: 17,
                  weight: FontWeight.w700,
                  letterSpacing: -0.25,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Real people, around the clock.',
                style: appText(
                  size: 11.2,
                  weight: FontWeight.w500,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 16),
              _SupportTile(
                icon: Icons.call_rounded,
                title: 'Call member support',
                subtitle: '+1 (800) 555-0147 · 24/7',
                onTap: () => contact(
                  'Connecting you to member support…',
                  Icons.call_rounded,
                ),
              ),
              const SizedBox(height: 9),
              _SupportTile(
                icon: Icons.chat_bubble_rounded,
                title: 'Chat with a concierge',
                subtitle: 'Average reply time 2 minutes',
                onTap: () => contact(
                  'Member concierge is joining the chat…',
                  Icons.chat_bubble_rounded,
                ),
              ),
              const SizedBox(height: 9),
              _SupportTile(
                icon: Icons.mail_rounded,
                title: 'Email us',
                subtitle: 'care@harmonyhealth.com',
                onTap: () => contact(
                  'Support request drafted · care@harmonyhealth.com',
                  Icons.mail_rounded,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.bg,
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'More',
                style: appText(
                  size: 28,
                  weight: FontWeight.w700,
                  letterSpacing: -0.65,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Manage your account and preferences.',
                style: appText(
                  size: 12,
                  weight: FontWeight.w500,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 22),
              Pressable(
                onTap: () => _showInfoSheet(
                  title: 'Personal details',
                  subtitle: 'Your Harmony Health member profile',
                  rows: const [
                    ('Full name', 'Willie Schulist'),
                    ('Email', AppData.userEmail),
                    ('Phone', '+1 (718) 555-0134'),
                    ('Date of birth', 'March 14, 1988'),
                    ('Member ID', AppData.memberId),
                  ],
                ),
                semanticLabel: 'Personal details',
                scale: 0.988,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEFEFD),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(color: const Color(0xFFEFEFEC)),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.ink.withValues(alpha: 0.05),
                        blurRadius: 22,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFFFE0CB),
                            width: 2,
                          ),
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/images/avatar_willie.jpg',
                            ),
                            fit: BoxFit.cover,
                            alignment: Alignment(0, -0.4),
                          ),
                        ),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppData.userName,
                              style: appText(
                                size: 15.5,
                                weight: FontWeight.w700,
                                letterSpacing: -0.25,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              AppData.userEmail,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: appText(
                                size: 10.5,
                                weight: FontWeight.w500,
                                color: AppColors.muted,
                              ),
                            ),
                            const SizedBox(height: 7),
                            const CategoryChip(
                              label: 'Premium member',
                              height: 22,
                              fontSize: 9.6,
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: AppColors.mutedLight,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const SectionHeader(title: 'Account'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEFEFD),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFEFEFEC)),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.ink.withValues(alpha: 0.04),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _MoreTile(
                      icon: Icons.person_rounded,
                      label: 'Personal details',
                      onTap: () => _showInfoSheet(
                        title: 'Personal details',
                        subtitle: 'Your Harmony Health member profile',
                        rows: const [
                          ('Full name', 'Willie Schulist'),
                          ('Email', AppData.userEmail),
                          ('Phone', '+1 (718) 555-0134'),
                          ('Date of birth', 'March 14, 1988'),
                          ('Member ID', AppData.memberId),
                        ],
                      ),
                    ),
                    const _MenuDivider(),
                    _MoreTile(
                      icon: Icons.health_and_safety_rounded,
                      label: 'Insurance policy',
                      onTap: () => _showInfoSheet(
                        title: 'Insurance policy',
                        subtitle: 'Your active Harmony Health coverage',
                        rows: const [
                          ('Plan', AppData.planName),
                          ('Policy number', 'HMO-8827-4410'),
                          ('Coverage', 'Medical · Dental · Vision'),
                          ('Renewal date', 'January 01, 2026'),
                          ('Status', 'Active'),
                        ],
                        footnote:
                            'Your policy is active in all 50 states. Contact support before travel for international coverage.',
                      ),
                    ),
                    const _MenuDivider(),
                    _MoreTile(
                      icon: Icons.credit_card_rounded,
                      label: 'e-Cards',
                      onTap: () => Navigator.of(context).pushNamed('/ecards'),
                    ),
                    const _MenuDivider(),
                    _MoreTile(
                      icon: Icons.payments_rounded,
                      label: 'Payment methods',
                      onTap: () => _showInfoSheet(
                        title: 'Payment methods',
                        subtitle: 'Saved methods for premiums and top-ups',
                        rows: const [
                          ('Visa', '•••• 4821 · Default'),
                          ('Mastercard', '•••• 9042'),
                          ('Harmony Wallet', '\$1,240.00'),
                        ],
                      ),
                    ),
                    const _MenuDivider(),
                    _MoreTile(
                      icon: Icons.notifications_rounded,
                      label: 'Notifications',
                      trailing: Switch(
                        value: _notifications,
                        activeThumbColor: Colors.white,
                        activeTrackColor: AppColors.accent,
                        inactiveThumbColor: Colors.white,
                        inactiveTrackColor: const Color(0xFFDADAD7),
                        trackOutlineColor: const WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                        onChanged: (value) {
                          setState(() => _notifications = value);
                          showAppSnack(
                            context,
                            value
                                ? 'Notifications turned on'
                                : 'Notifications paused',
                            icon: value
                                ? Icons.notifications_active_rounded
                                : Icons.notifications_off_rounded,
                          );
                        },
                      ),
                    ),
                    const _MenuDivider(),
                    _MoreTile(
                      icon: Icons.support_agent_rounded,
                      label: 'Help & Support',
                      onTap: _showHelpSheet,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Center(
                child: Text(
                  'Harmony Health · Version 1.0.0',
                  style: appText(
                    size: 10.2,
                    weight: FontWeight.w500,
                    color: AppColors.mutedLight,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Row(
        children: [
          SoftIconBadge(
            icon: icon,
            size: 38,
            iconSize: 17,
            background: const Color(0xFFF3F3F0),
            color: AppColors.inkSoft,
            radius: 12,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: appText(size: 12.8, weight: FontWeight.w600),
            ),
          ),
          trailing ??
              const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColors.mutedLight,
              ),
        ],
      ),
    );
    if (onTap == null) return content;
    return Pressable(
      onTap: onTap,
      semanticLabel: label,
      scale: 0.99,
      child: content,
    );
  }
}

class _MenuDivider extends StatelessWidget {
  const _MenuDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 58),
      child: Divider(height: 1),
    );
  }
}

class _SupportTile extends StatelessWidget {
  const _SupportTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: title,
      scale: 0.985,
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F4),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFEEEEEA)),
        ),
        child: Row(
          children: [
            SoftIconBadge(
              icon: icon,
              size: 40,
              iconSize: 18,
              background: Colors.white,
              color: AppColors.accentDeep,
              radius: 13,
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: appText(size: 12.3, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: appText(
                      size: 10.3,
                      weight: FontWeight.w500,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_rounded,
              size: 16,
              color: AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}
