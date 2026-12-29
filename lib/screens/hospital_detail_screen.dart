import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/map_background.dart';
import 'hospitals_screen.dart';

class HospitalDetailScreen extends StatefulWidget {
  const HospitalDetailScreen({
    super.key,
    required this.hospital,
    this.viewMode = HospitalViewMode.list,
  });

  final Hospital hospital;
  final HospitalViewMode viewMode;

  @override
  State<HospitalDetailScreen> createState() => _HospitalDetailScreenState();
}

class _HospitalDetailScreenState extends State<HospitalDetailScreen> {
  bool _saved = false;

  int get _hospitalIndex =>
      AppData.hospitals.indexWhere((item) => item.id == widget.hospital.id);

  void _openMarkerHospital(int index) {
    if (index == _hospitalIndex) return;
    Navigator.of(
      context,
    ).pushReplacementNamed('/hospitals/${AppData.hospitals[index].id}');
  }

  void _goBack() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed('/hospitals');
    }
  }

  void _switchMode(HospitalViewMode mode) {
    if (mode == HospitalViewMode.map) return;
    Navigator.of(context).pushReplacementNamed('/hospitals?view=list');
  }

  void _showDirections() {
    showAppSheet<void>(
      context: context,
      builder: (sheetContext) {
        return AppSheetFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const SoftIconBadge(
                    icon: Icons.near_me_rounded,
                    background: Color(0xFFFFE5D5),
                    color: AppColors.accentDeep,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Directions',
                          style: appText(
                            size: 17,
                            weight: FontWeight.w700,
                            letterSpacing: -0.25,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.hospital.name,
                          style: appText(
                            size: 11.5,
                            weight: FontWeight.w500,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F5F2),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFECEBE7)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            color: AppColors.ink,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.arrow_upward_rounded,
                            size: 17,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${widget.hospital.distance.replaceAll('km', ' km')} · 8 min by car',
                                style: appText(
                                  size: 13,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Fastest route via Fenimore St',
                                style: appText(
                                  size: 11,
                                  weight: FontWeight.w500,
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          size: 14,
                          color: AppColors.accentDeep,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${widget.hospital.address}, Brooklyn, NY 11225',
                            style: appText(
                              size: 11,
                              weight: FontWeight.w500,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              AppPrimaryButton(
                label: 'Start navigation',
                icon: Icons.navigation_rounded,
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  Future<void>.delayed(const Duration(milliseconds: 200), () {
                    if (!mounted) return;
                    showAppSnack(
                      context,
                      'Navigation started to ${widget.hospital.name}',
                      icon: Icons.navigation_rounded,
                    );
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showCallDialog() {
    showDialog<void>(
      context: context,
      barrierColor: const Color(0x66121216),
      builder: (dialogContext) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SoftIconBadge(
                  icon: Icons.phone_in_talk_rounded,
                  size: 52,
                  iconSize: 22,
                  background: Color(0xFFFFE5D5),
                  color: AppColors.accentDeep,
                  radius: 20,
                ),
                const SizedBox(height: 14),
                Text(
                  'Call ${widget.hospital.name}?',
                  textAlign: TextAlign.center,
                  style: appText(
                    size: 16.5,
                    weight: FontWeight.w700,
                    letterSpacing: -0.25,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.hospital.phone,
                  style: appText(
                    size: 13,
                    weight: FontWeight.w600,
                    color: AppColors.accentDeep,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.hospital.closingTime == '24 hours'
                      ? 'Reception is open 24 hours'
                      : 'Reception is open until ${widget.hospital.closingTime}',
                  style: appText(
                    size: 11,
                    weight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Pressable(
                        onTap: () => Navigator.of(dialogContext).pop(),
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4F4F1),
                            borderRadius: BorderRadius.circular(23),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Cancel',
                            style: appText(
                              size: 12.5,
                              weight: FontWeight.w600,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Pressable(
                        onTap: () {
                          Navigator.of(dialogContext).pop();
                          Future<void>.delayed(
                            const Duration(milliseconds: 200),
                            () {
                              if (!mounted) return;
                              showAppSnack(
                                context,
                                'Calling ${widget.hospital.name}…',
                                icon: Icons.phone_in_talk_rounded,
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: AppColors.darkPill,
                            borderRadius: BorderRadius.circular(23),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Call now',
                            style: appText(
                              size: 12.5,
                              weight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showMoreSheet() {
    showAppSheet<void>(
      context: context,
      builder: (sheetContext) {
        Widget action({
          required IconData icon,
          required String label,
          String? trailing,
          required VoidCallback onTap,
        }) {
          return Pressable(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                children: [
                  SoftIconBadge(icon: icon, size: 40, iconSize: 18),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      label,
                      style: appText(
                        size: 13.5,
                        weight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  if (trailing != null)
                    Text(
                      trailing,
                      style: appText(
                        size: 11,
                        weight: FontWeight.w500,
                        color: AppColors.muted,
                      ),
                    ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 19,
                    color: AppColors.mutedLight,
                  ),
                ],
              ),
            ),
          );
        }

        return AppSheetFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.hospital.name,
                style: appText(
                  size: 17,
                  weight: FontWeight.w700,
                  letterSpacing: -0.25,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                widget.hospital.category,
                style: appText(
                  size: 11.5,
                  weight: FontWeight.w500,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 16),
              action(
                icon: _saved
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                label: _saved ? 'Remove from favourites' : 'Save to favourites',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  setState(() => _saved = !_saved);
                  Future<void>.delayed(const Duration(milliseconds: 200), () {
                    if (!mounted) return;
                    showAppSnack(
                      context,
                      _saved
                          ? 'Saved to your favourite hospitals'
                          : 'Removed from favourites',
                      icon: _saved
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                    );
                  });
                },
              ),
              action(
                icon: Icons.share_rounded,
                label: 'Share hospital',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  Future<void>.delayed(const Duration(milliseconds: 200), () {
                    if (!mounted) return;
                    showAppSnack(
                      context,
                      'Hospital details ready to share',
                      icon: Icons.ios_share_rounded,
                    );
                  });
                },
              ),
              action(
                icon: Icons.event_available_rounded,
                label: 'Book an appointment',
                trailing: 'Earliest today',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  Future<void>.delayed(const Duration(milliseconds: 200), () {
                    if (!mounted) return;
                    showAppSnack(
                      context,
                      'Appointment request sent to ${widget.hospital.name}',
                      icon: Icons.event_available_rounded,
                    );
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final hospital = widget.hospital;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F0EC),
      body: Stack(
        children: [
          Positioned.fill(
            child: MapBackground(
              variant: MapVariant.detail,
              faded: true,
              selectedHospitalIndex: _hospitalIndex,
              onMarkerTap: _openMarkerHospital,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.16),
                    Colors.white.withValues(alpha: 0.0),
                    Colors.white.withValues(alpha: 0.14),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              padding: EdgeInsets.fromLTRB(20, topInset + 12 + 44 + 36, 20, 40),
              child: _HospitalDetailCard(
                hospital: hospital,
                saved: _saved,
                onDirection: _showDirections,
                onCall: _showCallDialog,
                onMore: _showMoreSheet,
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 136,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFFF6F5F2).withValues(alpha: 0.9),
                      const Color(0xFFF6F5F2).withValues(alpha: 0.35),
                      const Color(0xFFF6F5F2).withValues(alpha: 0),
                    ],
                    stops: const [0.0, 0.55, 1.0],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: topInset + 12,
            left: 20,
            right: 20,
            child: HospitalsHeader(
              mode: HospitalViewMode.map,
              onBack: _goBack,
              onModeChanged: _switchMode,
            ),
          ),
        ],
      ),
    );
  }
}

class _HospitalDetailCard extends StatelessWidget {
  const _HospitalDetailCard({
    required this.hospital,
    required this.saved,
    required this.onDirection,
    required this.onCall,
    required this.onMore,
  });

  final Hospital hospital;
  final bool saved;
  final VoidCallback onDirection;
  final VoidCallback onCall;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final categoryColors = hospitalCategoryColors(hospital.category);
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFEFEFD).withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.96)),
        boxShadow: AppColors.shadowCard,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 272,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    hospital.image,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withValues(alpha: 0.0),
                          Colors.white.withValues(alpha: 0.0),
                          const Color(0xFFFEFEFD).withValues(alpha: 0.62),
                          const Color(0xFFFEFEFD),
                        ],
                        stops: const [0.0, 0.64, 0.88, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoryChip(
                    label: hospital.category,
                    height: 26,
                    fontSize: 10.5,
                    background: categoryColors.background,
                    foreground: categoryColors.foreground,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    hospital.name,
                    style: appText(
                      size: 21.5,
                      weight: FontWeight.w700,
                      letterSpacing: -0.55,
                      height: 1.24,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        size: 15,
                        color: Color(0xFF98989D),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${hospital.address} (${hospital.distance})',
                        style: appText(
                          size: 11.8,
                          weight: FontWeight.w500,
                          color: const Color(0xFF85858A),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        size: 15,
                        color: Color(0xFF98989D),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        hospital.closingTime == '24 hours'
                            ? '${hospital.status}  ·  Open 24 hours'
                            : '${hospital.status}  ·  Close at ${hospital.closingTime}',
                        style: appText(
                          size: 11.8,
                          weight: FontWeight.w500,
                          color: const Color(0xFF66666B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Pressable(
                        onTap: onDirection,
                        semanticLabel: 'Direction',
                        child: Container(
                          height: 48,
                          width: 154,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFF3B3B40), Color(0xFF1D1D21)],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.12),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.ink.withValues(alpha: 0.26),
                                blurRadius: 18,
                                offset: const Offset(0, 9),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.arrow_outward_rounded,
                                size: 17,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 7),
                              Text(
                                'Direction',
                                style: appText(
                                  size: 12.8,
                                  weight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      CircleIconButton(
                        icon: Icons.phone_in_talk_rounded,
                        size: 48,
                        iconSize: 19,
                        background: const Color(0xFFEFEFED),
                        borderColor: Colors.white.withValues(alpha: 0.75),
                        semanticLabel: 'Call hospital',
                        onTap: onCall,
                      ),
                      const SizedBox(width: 10),
                      CircleIconButton(
                        icon: saved
                            ? Icons.bookmark_rounded
                            : Icons.more_horiz_rounded,
                        size: 48,
                        iconSize: 21,
                        background: const Color(0xFFEFEFED),
                        borderColor: Colors.white.withValues(alpha: 0.75),
                        semanticLabel: 'More options',
                        onTap: onMore,
                      ),
                    ],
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
