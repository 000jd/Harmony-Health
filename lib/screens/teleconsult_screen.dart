import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TeleconsultScreen extends StatelessWidget {
  const TeleconsultScreen({super.key});

  void _joinConsultation(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      barrierColor: const Color(0xCC0C0C0F),
      builder: (_) => _VideoCallSheet(
        onEnded: () {
          Future<void>.delayed(const Duration(milliseconds: 220), () {
            if (!context.mounted) return;
            showAppSnack(
              context,
              'Consultation ended · Visit notes saved',
              icon: Icons.check_circle_rounded,
            );
          });
        },
      ),
    );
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
                title: 'Teleconsult',
                subtitle: 'Your upcoming video visit',
                onBack: () => navigateBack(context),
              ),
              const SizedBox(height: 22),
              _DoctorHeroCard(),
              const SizedBox(height: 16),
              const _AppointmentDetailsCard(),
              const SizedBox(height: 22),
              const SectionHeader(title: 'Included in your visit'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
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
                    CheckedBullet(text: 'Lab Test Booking Option Available'),
                    SizedBox(height: 11),
                    CheckedBullet(
                      text: 'Digital Prescription Issued ',
                      highlight: '(Covered by Insurance)',
                    ),
                    SizedBox(height: 11),
                    CheckedBullet(text: 'Secure, private video consultation'),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              AppPrimaryButton(
                label: 'Join Consultation',
                icon: Icons.videocam_rounded,
                onTap: () => _joinConsultation(context),
              ),
              const SizedBox(height: 11),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.lock_rounded,
                      size: 11,
                      color: AppColors.mutedLight,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      'Your visit is private and end-to-end encrypted',
                      style: appText(
                        size: 10.2,
                        weight: FontWeight.w500,
                        color: AppColors.mutedLight,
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

class _DoctorHeroCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE3D1), Color(0xFFFFF1E7), Color(0xFFFFFFFF)],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFB65B2E).withValues(alpha: 0.1),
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
            top: -52,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.44),
                  width: 26,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 82,
                  height: 82,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF4A2813).withValues(alpha: 0.2),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                    image: const DecorationImage(
                      image: AssetImage('assets/images/doctor_emily.jpg'),
                      fit: BoxFit.cover,
                      alignment: Alignment(0, -0.35),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dr. Emily Carter',
                        style: appText(
                          size: 19.5,
                          weight: FontWeight.w700,
                          letterSpacing: -0.4,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Family Medicine · Harmony Medical Group',
                        style: appText(
                          size: 10.5,
                          weight: FontWeight.w500,
                          color: const Color(0xFF8A6655),
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF57E49),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Video',
                              style: appText(
                                size: 9.8,
                                weight: FontWeight.w600,
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.82),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  size: 12,
                                  color: Color(0xFFF08B32),
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  '4.9 · 12 yrs experience',
                                  style: appText(
                                    size: 9.5,
                                    weight: FontWeight.w600,
                                    color: AppColors.inkSoft,
                                    height: 1.1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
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

class _AppointmentDetailsCard extends StatelessWidget {
  const _AppointmentDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
          Row(
            children: [
              Expanded(
                child: _DetailCell(
                  icon: Icons.calendar_today_rounded,
                  label: 'Date',
                  value: 'June 10, 2025',
                ),
              ),
              Container(width: 1, height: 38, color: const Color(0xFFEFEFEC)),
              const SizedBox(width: 14),
              const Expanded(
                child: _DetailCell(
                  icon: Icons.schedule_rounded,
                  label: 'Time',
                  value: '10:00 AM',
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 13),
            child: Divider(height: 1),
          ),
          Row(
            children: [
              const Expanded(
                child: _DetailCell(
                  icon: Icons.timer_outlined,
                  label: 'Duration',
                  value: '20 minutes',
                ),
              ),
              Container(width: 1, height: 38, color: const Color(0xFFEFEFEC)),
              const SizedBox(width: 14),
              Expanded(
                child: Row(
                  children: [
                    const SoftIconBadge(
                      icon: Icons.check_circle_rounded,
                      size: 34,
                      iconSize: 16,
                      background: Color(0xFFE8F4ED),
                      color: AppColors.success,
                      radius: 11,
                    ),
                    const SizedBox(width: 9),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Status',
                          style: appText(
                            size: 9.8,
                            weight: FontWeight.w500,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Confirmed',
                          style: appText(
                            size: 12,
                            weight: FontWeight.w700,
                            color: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailCell extends StatelessWidget {
  const _DetailCell({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SoftIconBadge(
          icon: icon,
          size: 34,
          iconSize: 15.5,
          background: const Color(0xFFFFE7D9),
          color: AppColors.accentDeep,
          radius: 11,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: appText(
                  size: 9.8,
                  weight: FontWeight.w500,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: appText(size: 12, weight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _VideoCallSheet extends StatefulWidget {
  const _VideoCallSheet({required this.onEnded});

  final VoidCallback onEnded;

  @override
  State<_VideoCallSheet> createState() => _VideoCallSheetState();
}

class _VideoCallSheetState extends State<_VideoCallSheet> {
  bool _connected = false;
  bool _muted = false;
  bool _cameraOn = true;
  bool _speakerOn = true;
  Timer? _connectTimer;

  @override
  void initState() {
    super.initState();
    _connectTimer = Timer(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _connected = true);
    });
  }

  @override
  void dispose() {
    _connectTimer?.cancel();
    super.dispose();
  }

  void _endCall() {
    Navigator.of(context).pop();
    widget.onEnded();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 0.86;
    return Container(
      height: height,
      decoration: const BoxDecoration(
        color: Color(0xFF17171A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF62473A),
                  Color(0xFF3A2E2B),
                  Color(0xFF1D1C20),
                  Color(0xFF131316),
                ],
                stops: [0.0, 0.34, 0.72, 1.0],
              ),
            ),
          ),
          Positioned(
            left: -60,
            top: 80,
            child: Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF0824D).withValues(alpha: 0.16),
              ),
            ),
          ),
          Positioned(
            right: -80,
            bottom: 120,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.lock_rounded,
                              size: 11,
                              color: Colors.white70,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'End-to-end encrypted',
                              style: appText(
                                size: 9.8,
                                weight: FontWeight.w500,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: _connected
                              ? const Color(0xFF2F7B58)
                              : Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _connected ? 'Connected' : 'Connecting',
                              style: appText(
                                size: 9.8,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 126,
                                height: 126,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.78),
                                    width: 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.34,
                                      ),
                                      blurRadius: 34,
                                      offset: const Offset(0, 16),
                                    ),
                                  ],
                                  image: const DecorationImage(
                                    image: AssetImage(
                                      'assets/images/doctor_emily.jpg',
                                    ),
                                    fit: BoxFit.cover,
                                    alignment: Alignment(0, -0.35),
                                  ),
                                ),
                              ),
                              if (_connected)
                                Positioned(
                                  right: 8,
                                  bottom: 8,
                                  child: Container(
                                    width: 22,
                                    height: 22,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF39A875),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color(0xFF1D1C20),
                                        width: 3,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          Text(
                            _connected
                                ? 'Dr. Emily Carter'
                                : 'Connecting to Dr. Emily Carter…',
                            style: appText(
                              size: 19,
                              weight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.35,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            _connected
                                ? 'Connected · Your consultation is live'
                                : 'Setting up your secure consultation room',
                            style: appText(
                              size: 11.5,
                              weight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.62),
                            ),
                          ),
                          if (!_connected) ...[
                            const SizedBox(height: 22),
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  if (_connected)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: 96,
                        height: 126,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFFF7B188),
                              Color(0xFFE96C39),
                              Color(0xFF9F3A20),
                            ],
                          ),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.24),
                          ),
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/images/avatar_willie.jpg',
                            ),
                            fit: BoxFit.cover,
                            alignment: Alignment(0, -0.35),
                          ),
                        ),
                        alignment: Alignment.bottomLeft,
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.44),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'You',
                            style: appText(
                              size: 9,
                              weight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _CallControl(
                        icon: _muted
                            ? Icons.mic_off_rounded
                            : Icons.mic_rounded,
                        active: _muted,
                        semanticLabel: _muted ? 'Unmute' : 'Mute',
                        onTap: () => setState(() => _muted = !_muted),
                      ),
                      const SizedBox(width: 14),
                      _CallControl(
                        icon: _cameraOn
                            ? Icons.videocam_rounded
                            : Icons.videocam_off_rounded,
                        active: !_cameraOn,
                        semanticLabel: _cameraOn
                            ? 'Turn camera off'
                            : 'Turn camera on',
                        onTap: () => setState(() => _cameraOn = !_cameraOn),
                      ),
                      const SizedBox(width: 14),
                      _CallControl(
                        icon: _speakerOn
                            ? Icons.volume_up_rounded
                            : Icons.volume_off_rounded,
                        semanticLabel: _speakerOn
                            ? 'Turn speaker off'
                            : 'Turn speaker on',
                        active: !_speakerOn,
                        onTap: () => setState(() => _speakerOn = !_speakerOn),
                      ),
                      const SizedBox(width: 14),
                      Pressable(
                        onTap: _endCall,
                        semanticLabel: 'End call',
                        child: Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE24E3E),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFFE24E3E,
                                ).withValues(alpha: 0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.call_end_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  Text(
                    'End consultation',
                    style: appText(
                      size: 10.5,
                      weight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CallControl extends StatelessWidget {
  const _CallControl({
    required this.icon,
    required this.semanticLabel,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white.withValues(alpha: 0.13),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 21,
          color: active ? AppColors.ink : Colors.white,
        ),
      ),
    );
  }
}
