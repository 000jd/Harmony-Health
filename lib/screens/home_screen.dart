import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/ecard_face.dart';
import '../widgets/event_poster_card.dart';
import '../widgets/hero_background.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    final topPad = math.max(topInset + 62.0, 110.0);

    return ColoredBox(
      color: AppColors.bg,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: Stack(
          children: [
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 438,
              child: HeroBackground(),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: topPad),
                Text(
                  'Welcome Back',
                  textAlign: TextAlign.center,
                  style: appText(
                    size: 14.5,
                    weight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.96),
                    letterSpacing: 0.1,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  AppData.userName,
                  textAlign: TextAlign.center,
                  style: appText(
                    size: 29.5,
                    weight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.6,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 68),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: _ClaimsBanner(
                    onTap: () => Navigator.of(context).pushNamed('/claims'),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _PremiumCard(
                    onTap: () => Navigator.of(context).pushNamed('/premium'),
                  ),
                ),
                const SizedBox(height: 28),
                const _ServicesSection(),
                const SizedBox(height: 58),
                const _EventsSection(),
                const SizedBox(height: 28),
                const _ECardsSection(),
                const SizedBox(height: 28),
                const _TeleconsultSection(),
                const SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ClaimsBanner extends StatelessWidget {
  const _ClaimsBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: 'You have 2 claims in progress',
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Color(0x246B2A0A),
              blurRadius: 24,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              padding: const EdgeInsets.only(left: 10, right: 14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xCCF5B184), Color(0xBFFFE2CF)],
                ),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.74),
                  width: 1.3,
                ),
              ),
              child: Row(
                children: [
                  const _ClaimReceiptBadge(count: '2'),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      'You have 2 claims in progress',
                      style: appText(
                        size: 13,
                        weight: FontWeight.w600,
                        color: const Color(0xFF342A25),
                        letterSpacing: -0.1,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: Color(0xFF64564F),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ClaimReceiptBadge extends StatelessWidget {
  const _ClaimReceiptBadge({required this.count});

  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 38,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55D95624),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipPath(
        clipper: _ReceiptTicketClipper(),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFF9956), Color(0xFFEC6329)],
            ),
          ),
          child: Align(
            alignment: const Alignment(0, -0.16),
            child: Text(
              count,
              style: appText(
                size: 15.5,
                weight: FontWeight.w700,
                color: Colors.white,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReceiptTicketClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final r = w * 0.3;
    final tooth = h * 0.14;
    return Path()
      ..moveTo(r, 0)
      ..lineTo(w - r, 0)
      ..quadraticBezierTo(w, 0, w, r)
      ..lineTo(w, h - tooth)
      ..lineTo(w * 0.83, h)
      ..lineTo(w * 0.66, h - tooth)
      ..lineTo(w * 0.5, h)
      ..lineTo(w * 0.34, h - tooth)
      ..lineTo(w * 0.17, h)
      ..lineTo(0, h - tooth)
      ..lineTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _PremiumCard extends StatelessWidget {
  const _PremiumCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 196,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFFDFDFC)],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white, width: 1.2),
        boxShadow: AppColors.shadowCard,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            const Positioned(
              right: 10,
              top: 10,
              child: IgnorePointer(child: ReceiptIllustration()),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '3 Upcoming Premiums',
                    style: appText(
                      size: 16.2,
                      weight: FontWeight.w700,
                      letterSpacing: -0.25,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time_rounded,
                        size: 13,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Due in 27 days',
                        style: appText(
                          size: 11.5,
                          weight: FontWeight.w500,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Divider(height: 1, thickness: 1),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '\$2,322.98',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: appText(
                            size: 14.4,
                            weight: FontWeight.w600,
                            letterSpacing: -0.15,
                          ),
                        ),
                      ),
                      Pressable(
                        onTap: onTap,
                        semanticLabel: 'View Premium',
                        child: Container(
                          height: 42,
                          padding: const EdgeInsets.symmetric(horizontal: 23),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFF3B3B40), Color(0xFF1D1D21)],
                            ),
                            borderRadius: BorderRadius.circular(21),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.12),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.ink.withValues(alpha: 0.28),
                                blurRadius: 18,
                                offset: const Offset(0, 9),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'View Premium',
                            style: appText(
                              size: 12.2,
                              weight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: -0.05,
                            ),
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
      ),
    );
  }
}

class _ServicesSection extends StatelessWidget {
  const _ServicesSection();

  @override
  Widget build(BuildContext context) {
    final rowOne = AppData.services.sublist(0, 3);
    final rowTwo = AppData.services.sublist(3, 6);

    Widget row(List<ServiceItem> items) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 9),
            _ServicePill(
              item: items[i],
              onTap: () => Navigator.of(context).pushNamed(items[i].route),
            ),
          ],
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: SectionHeader(title: 'Services'),
        ),
        const SizedBox(height: 14),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          clipBehavior: Clip.hardEdge,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [row(rowOne), const SizedBox(height: 10), row(rowTwo)],
          ),
        ),
      ],
    );
  }
}

class _ServicePill extends StatelessWidget {
  const _ServicePill({required this.item, required this.onTap});

  final ServiceItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: item.label,
      scale: 0.96,
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 17),
        decoration: BoxDecoration(
          color: const Color(0xFFFEFEFD).withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(21),
          border: Border.all(color: const Color(0xFFF0F0ED), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.045),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(item.icon, size: 16.5, color: const Color(0xFF919196)),
            const SizedBox(width: 7),
            Text(
              item.label,
              maxLines: 1,
              softWrap: false,
              style: appText(
                size: 11.2,
                weight: FontWeight.w600,
                color: const Color(0xFF343438),
                letterSpacing: -0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventsSection extends StatelessWidget {
  const _EventsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: SectionHeader(title: 'Events'),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 272,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: AppData.events.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final event = AppData.events[index];
              return EventPosterCard(
                event: event,
                onTap: () =>
                    Navigator.of(context).pushNamed('/events/${event.id}'),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ECardsSection extends StatelessWidget {
  const _ECardsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: SectionHeader(title: 'e-Cards'),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 196,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: AppData.eCards.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final card = AppData.eCards[index];
              return Pressable(
                onTap: () =>
                    Navigator.of(context).pushNamed('/ecards?id=${card.id}'),
                semanticLabel: 'e-Card ${card.number}',
                scale: 0.975,
                child: Container(
                  width: 306,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.ink.withValues(alpha: 0.14),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ECardFace(item: card, radius: 26, scale: 1.3),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TeleconsultSection extends StatelessWidget {
  const _TeleconsultSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: SectionHeader(title: 'Latest Teleconsult'),
          ),
          const SizedBox(height: 14),
          Pressable(
            onTap: () => Navigator.of(context).pushNamed('/teleconsult'),
            semanticLabel: 'Latest Teleconsult with Dr. Emily Carter',
            scale: 0.985,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 17),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F1EF),
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: Colors.white.withValues(alpha: 0.66)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.ink.withValues(alpha: 0.035),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFF4E6DC),
                            width: 2,
                          ),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/doctor_emily.jpg'),
                            fit: BoxFit.cover,
                            alignment: Alignment(0, -0.35),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dr. Emily Carter',
                              style: appText(
                                size: 15,
                                weight: FontWeight.w700,
                                letterSpacing: -0.25,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 8),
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
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: const Color(0xFFE9E9E6),
                                      ),
                                    ),
                                    child: Text(
                                      'June 10, 2025  |  10:00 AM',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: appText(
                                        size: 9.8,
                                        weight: FontWeight.w600,
                                        color: const Color(0xFF35353A),
                                        height: 1.1,
                                      ),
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
                  const SizedBox(height: 15),
                  const Divider(height: 1, thickness: 1),
                  const SizedBox(height: 14),
                  const CheckedBullet(
                    text: 'Lab Test Booking Option Available',
                  ),
                  const SizedBox(height: 9),
                  const CheckedBullet(
                    text: 'Digital Prescription Issued ',
                    highlight: '(Covered by Insurance)',
                    fontSize: 10.8,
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
