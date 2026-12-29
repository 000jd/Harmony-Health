import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ClaimsPage extends StatefulWidget {
  const ClaimsPage({super.key});

  @override
  State<ClaimsPage> createState() => _ClaimsPageState();
}

class _ClaimsPageState extends State<ClaimsPage> {
  int _filter = 0;

  List<ClaimItem> get _visibleClaims {
    if (_filter == 1) {
      return AppData.claims
          .where((claim) => claim.status != ClaimStatus.approved)
          .toList();
    }
    if (_filter == 2) {
      return AppData.claims
          .where((claim) => claim.status == ClaimStatus.approved)
          .toList();
    }
    return AppData.claims;
  }

  @override
  Widget build(BuildContext context) {
    final activeCount = AppData.claims
        .where((claim) => claim.status != ClaimStatus.approved)
        .length;
    final totalClaimed = AppData.claims.fold<double>(
      0,
      (sum, claim) => sum + claim.amount,
    );
    final reimbursed = AppData.claims
        .where((claim) => claim.status == ClaimStatus.approved)
        .fold<double>(0, (sum, claim) => sum + claim.amount);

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
                          'Claims',
                          style: appText(
                            size: 28,
                            weight: FontWeight.w700,
                            letterSpacing: -0.65,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Track reimbursements and claim progress.',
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
                    icon: Icons.support_agent_rounded,
                    semanticLabel: 'Contact claims support',
                    onTap: () => showAppSnack(
                      context,
                      'Claims support is online · Average reply 2 min',
                      icon: Icons.support_agent_rounded,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              _ClaimsSummary(
                activeCount: activeCount,
                totalClaimed: totalClaimed,
                reimbursed: reimbursed,
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                clipBehavior: Clip.none,
                child: Row(
                  children: [
                    _FilterChip(
                      label: 'All claims',
                      count: AppData.claims.length,
                      selected: _filter == 0,
                      onTap: () => setState(() => _filter = 0),
                    ),
                    const SizedBox(width: 8),
                    _FilterChip(
                      label: 'In progress',
                      count: activeCount,
                      selected: _filter == 1,
                      onTap: () => setState(() => _filter = 1),
                    ),
                    const SizedBox(width: 8),
                    _FilterChip(
                      label: 'Approved',
                      count: AppData.claims.length - activeCount,
                      selected: _filter == 2,
                      onTap: () => setState(() => _filter = 2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              for (final claim in _visibleClaims) ...[
                _ClaimCard(claim: claim, onTap: () => _showClaimDetails(claim)),
                const SizedBox(height: 11),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _showClaimDetails(ClaimItem claim) {
    showAppSheet<void>(
      context: context,
      builder: (sheetContext) => _ClaimDetailSheet(
        claim: claim,
        onPrimaryAction: () {
          Navigator.of(sheetContext).pop();
          Future<void>.delayed(const Duration(milliseconds: 200), () {
            if (!mounted) return;
            final message = switch (claim.status) {
              ClaimStatus.needsAction =>
                'Receipt uploaded · claim is back in review',
              ClaimStatus.inProgress => 'Claim summary downloaded as PDF',
              ClaimStatus.approved =>
                'Explanation of benefits downloaded as PDF',
            };
            showAppSnack(
              context,
              message,
              icon: claim.status == ClaimStatus.needsAction
                  ? Icons.upload_file_rounded
                  : Icons.download_done_rounded,
            );
          });
        },
      ),
    );
  }
}

class _ClaimsSummary extends StatelessWidget {
  const _ClaimsSummary({
    required this.activeCount,
    required this.totalClaimed,
    required this.reimbursed,
  });

  final int activeCount;
  final double totalClaimed;
  final double reimbursed;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 170),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFD2B3), Color(0xFFF6AE80)],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24A54B20),
            blurRadius: 26,
            offset: Offset(0, 14),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -44,
            top: -52,
            child: Container(
              width: 164,
              height: 164,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.32),
                  width: 26,
                ),
              ),
            ),
          ),
          Positioned(
            right: 44,
            bottom: -50,
            child: Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.14),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3E2B22).withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$activeCount claims in progress',
                        style: appText(
                          size: 10,
                          weight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'We’re handling your claims',
                  style: appText(
                    size: 17.5,
                    weight: FontWeight.w700,
                    color: const Color(0xFF33211A),
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'You’ll be notified as soon as there’s an update.',
                  style: appText(
                    size: 10.8,
                    weight: FontWeight.w500,
                    color: const Color(0xFF6F4A37),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _MiniStat(
                        label: 'Total claimed',
                        value: money(totalClaimed),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 32,
                      color: const Color(0x336A3A23),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _MiniStat(
                        label: 'Reimbursed',
                        value: money(reimbursed),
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

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: appText(
            size: 9.8,
            weight: FontWeight.w500,
            color: const Color(0xFF7A523D),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: appText(
            size: 15.5,
            weight: FontWeight.w700,
            color: const Color(0xFF33211A),
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: 'Filter: $label',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 13),
        decoration: BoxDecoration(
          color: selected ? AppColors.darkPill : const Color(0xFFFEFEFD),
          borderRadius: BorderRadius.circular(19),
          border: Border.all(
            color: selected ? AppColors.darkPill : const Color(0xFFEAEAE7),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: appText(
                size: 11,
                weight: FontWeight.w600,
                color: selected ? Colors.white : AppColors.inkSoft,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withValues(alpha: 0.16)
                    : const Color(0xFFF0F0ED),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$count',
                style: appText(
                  size: 9.5,
                  weight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.muted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String claimStatusLabel(ClaimStatus status) {
  return switch (status) {
    ClaimStatus.inProgress => 'In progress',
    ClaimStatus.needsAction => 'Action needed',
    ClaimStatus.approved => 'Approved',
  };
}

Color claimStatusForeground(ClaimStatus status) {
  return switch (status) {
    ClaimStatus.inProgress => const Color(0xFFB4531C),
    ClaimStatus.needsAction => const Color(0xFFB13A26),
    ClaimStatus.approved => const Color(0xFF2F7B58),
  };
}

Color claimStatusBackground(ClaimStatus status) {
  return switch (status) {
    ClaimStatus.inProgress => const Color(0xFFFFF0E2),
    ClaimStatus.needsAction => const Color(0xFFFFE7E1),
    ClaimStatus.approved => const Color(0xFFE8F4ED),
  };
}

IconData claimStatusIcon(ClaimStatus status) {
  return switch (status) {
    ClaimStatus.inProgress => Icons.hourglass_top_rounded,
    ClaimStatus.needsAction => Icons.error_outline_rounded,
    ClaimStatus.approved => Icons.check_circle_rounded,
  };
}

class _ClaimCard extends StatelessWidget {
  const _ClaimCard({required this.claim, required this.onTap});

  final ClaimItem claim;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = claimStatusForeground(claim.status);
    final bg = claimStatusBackground(claim.status);
    return Pressable(
      onTap: onTap,
      semanticLabel: claim.title,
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
        child: Column(
          children: [
            Row(
              children: [
                SoftIconBadge(
                  icon: claimStatusIcon(claim.status),
                  size: 44,
                  iconSize: 19,
                  background: bg,
                  color: fg,
                  radius: 14,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        claim.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: appText(
                          size: 13,
                          weight: FontWeight.w700,
                          letterSpacing: -0.15,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        claim.provider,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: appText(
                          size: 10.5,
                          weight: FontWeight.w500,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      money(claim.amount),
                      style: appText(
                        size: 13.5,
                        weight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      claim.date,
                      style: appText(
                        size: 9.8,
                        weight: FontWeight.w500,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    claimStatusLabel(claim.status),
                    style: appText(
                      size: 9.5,
                      weight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    claim.statusNote,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: appText(
                      size: 10,
                      weight: FontWeight.w500,
                      color: const Color(0xFF7B7B80),
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: AppColors.mutedLight,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ClaimDetailSheet extends StatelessWidget {
  const _ClaimDetailSheet({required this.claim, required this.onPrimaryAction});

  final ClaimItem claim;
  final VoidCallback onPrimaryAction;

  int get _activeStep {
    return switch (claim.status) {
      ClaimStatus.inProgress => 2,
      ClaimStatus.needsAction => 1,
      ClaimStatus.approved => 3,
    };
  }

  @override
  Widget build(BuildContext context) {
    final fg = claimStatusForeground(claim.status);
    final bg = claimStatusBackground(claim.status);
    final actionLabel = switch (claim.status) {
      ClaimStatus.needsAction => 'Upload receipt',
      ClaimStatus.inProgress => 'Download claim summary',
      ClaimStatus.approved => 'Download explanation of benefits',
    };
    final actionIcon = claim.status == ClaimStatus.needsAction
        ? Icons.upload_file_rounded
        : Icons.download_rounded;

    return AppSheetFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      claim.title,
                      style: appText(
                        size: 17,
                        weight: FontWeight.w700,
                        letterSpacing: -0.25,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${claim.provider} · ${claim.date}',
                      style: appText(
                        size: 11,
                        weight: FontWeight.w500,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                money(claim.amount),
                style: appText(
                  size: 18,
                  weight: FontWeight.w700,
                  letterSpacing: -0.4,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(claimStatusIcon(claim.status), size: 16, color: fg),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    claim.statusNote,
                    style: appText(
                      size: 10.8,
                      weight: FontWeight.w600,
                      color: fg,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Claim progress',
            style: appText(size: 12.5, weight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < claim.steps.length; i++)
            _TimelineStep(
              label: claim.steps[i],
              done: i < _activeStep || claim.status == ClaimStatus.approved,
              active: i == _activeStep && claim.status != ClaimStatus.approved,
              warning:
                  claim.status == ClaimStatus.needsAction && i == _activeStep,
              last: i == claim.steps.length - 1,
            ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F4),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              children: [
                _InfoRow(label: 'Claim ID', value: claim.id),
                const SizedBox(height: 8),
                _InfoRow(label: 'Reference', value: claim.reference),
                const SizedBox(height: 8),
                _InfoRow(label: 'Provider', value: claim.provider),
              ],
            ),
          ),
          const SizedBox(height: 18),
          AppPrimaryButton(
            label: actionLabel,
            icon: actionIcon,
            onTap: onPrimaryAction,
          ),
        ],
      ),
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.label,
    required this.done,
    required this.active,
    required this.warning,
    required this.last,
  });

  final String label;
  final bool done;
  final bool active;
  final bool warning;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final Color dotColor;
    if (warning) {
      dotColor = const Color(0xFFC44C35);
    } else if (done) {
      dotColor = AppColors.ink;
    } else if (active) {
      dotColor = AppColors.accent;
    } else {
      dotColor = const Color(0xFFD8D8D5);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 20,
          child: Column(
            children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done || active || warning
                      ? dotColor
                      : Colors.transparent,
                  border: Border.all(
                    color: dotColor,
                    width: done || active || warning ? 0 : 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: done
                    ? const Icon(
                        Icons.check_rounded,
                        size: 11,
                        color: Colors.white,
                      )
                    : warning
                    ? const Icon(
                        Icons.priority_high_rounded,
                        size: 11,
                        color: Colors.white,
                      )
                    : active
                    ? Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      )
                    : null,
              ),
              if (!last)
                Container(
                  width: 1.5,
                  height: 22,
                  color: done ? AppColors.ink : const Color(0xFFE2E2DF),
                ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Text(
              label,
              style: appText(
                size: 11.5,
                weight: done || active || warning
                    ? FontWeight.w600
                    : FontWeight.w500,
                color: done || active || warning
                    ? AppColors.ink
                    : AppColors.muted,
                height: 1.4,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: appText(
            size: 10.8,
            weight: FontWeight.w500,
            color: AppColors.muted,
          ),
        ),
        const Spacer(),
        Text(value, style: appText(size: 11, weight: FontWeight.w600)),
      ],
    );
  }
}
