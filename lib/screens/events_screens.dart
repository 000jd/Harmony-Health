import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = AppData.events.first;
    final rest = AppData.events.skip(1).toList();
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
                title: 'Events',
                subtitle: 'Insights, webinars & community moments',
                onBack: () => navigateBack(context),
              ),
              const SizedBox(height: 22),
              _FeaturedEventCard(
                event: featured,
                onTap: () =>
                    Navigator.of(context).pushNamed('/events/${featured.id}'),
              ),
              const SizedBox(height: 26),
              SectionHeader(
                title: 'More from Harmony',
                actionLabel: '${AppData.events.length} events',
              ),
              const SizedBox(height: 12),
              for (final event in rest) ...[
                _CompactEventCard(
                  event: event,
                  onTap: () =>
                      Navigator.of(context).pushNamed('/events/${event.id}'),
                ),
                const SizedBox(height: 11),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedEventCard extends StatelessWidget {
  const _FeaturedEventCard({required this.event, required this.onTap});

  final AppEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: event.title,
      scale: 0.988,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFEFEFD),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.08),
              blurRadius: 26,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 188,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(event.image, fit: BoxFit.cover),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.04),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.38),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    top: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F6F3).withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        event.tag,
                        style: appText(
                          size: 10,
                          weight: FontWeight.w600,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 15, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: appText(
                      size: 17,
                      weight: FontWeight.w700,
                      letterSpacing: -0.3,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_rounded,
                        size: 12,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '${event.date} · ${event.time}',
                        style: appText(
                          size: 10.5,
                          weight: FontWeight.w500,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    event.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: appText(
                      size: 11.3,
                      weight: FontWeight.w500,
                      color: const Color(0xFF74747A),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      Text(
                        'View event details',
                        style: appText(
                          size: 11.5,
                          weight: FontWeight.w700,
                          color: AppColors.accentDeep,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.arrow_forward_rounded,
                        size: 15,
                        color: AppColors.accentDeep,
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

class _CompactEventCard extends StatelessWidget {
  const _CompactEventCard({required this.event, required this.onTap});

  final AppEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      semanticLabel: event.title,
      scale: 0.988,
      child: Container(
        padding: const EdgeInsets.all(12),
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
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(17),
              child: SizedBox(
                width: 88,
                height: 92,
                child: Image.asset(event.image, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.tag.toUpperCase(),
                    style: appText(
                      size: 9,
                      weight: FontWeight.w700,
                      color: AppColors.accentDeep,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: appText(
                      size: 12.8,
                      weight: FontWeight.w700,
                      letterSpacing: -0.15,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.event_rounded,
                        size: 12,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${event.date} · ${event.location}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: appText(
                            size: 9.8,
                            weight: FontWeight.w500,
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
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
}

class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({super.key, required this.event});

  final AppEvent event;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  bool _registered = false;

  void _toggleRegistration() {
    setState(() => _registered = !_registered);
    showAppSnack(
      context,
      _registered
          ? 'You’re registered for ${widget.event.title}'
          : 'Registration cancelled',
      icon: _registered ? Icons.check_circle_rounded : Icons.event_busy_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: const EdgeInsets.only(bottom: 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 348,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(event.image, fit: BoxFit.cover),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.28),
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.22),
                              Colors.black.withValues(alpha: 0.8),
                            ],
                            stops: const [0.0, 0.3, 0.56, 1.0],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        right: 20,
                        bottom: 24,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFFF8F6F3,
                                ).withValues(alpha: 0.92),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                event.tag,
                                style: appText(
                                  size: 10,
                                  weight: FontWeight.w600,
                                  color: AppColors.inkSoft,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              event.title,
                              style: appText(
                                size: 23,
                                weight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: -0.5,
                                height: 1.25,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        child: Column(
                          children: [
                            _DetailInfoRow(
                              icon: Icons.calendar_today_rounded,
                              label: 'Date',
                              value: event.date,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 11),
                              child: Divider(height: 1),
                            ),
                            _DetailInfoRow(
                              icon: Icons.schedule_rounded,
                              label: 'Time',
                              value: event.time,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 11),
                              child: Divider(height: 1),
                            ),
                            _DetailInfoRow(
                              icon: Icons.location_on_rounded,
                              label: 'Location',
                              value: event.location,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'About this event'),
                      const SizedBox(height: 10),
                      Text(
                        event.description,
                        style: appText(
                          size: 12.3,
                          weight: FontWeight.w500,
                          color: const Color(0xFF6C6C72),
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'Good to know'),
                      const SizedBox(height: 12),
                      const CheckedBullet(
                        text: 'Complimentary for Harmony Health members',
                        fontSize: 12,
                      ),
                      const SizedBox(height: 10),
                      const CheckedBullet(
                        text: 'Live Q&A with clinical and benefits experts',
                        fontSize: 12,
                      ),
                      const SizedBox(height: 10),
                      const CheckedBullet(
                        text: 'Session recording shared with registered guests',
                        fontSize: 12,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: topInset + 12,
            left: 20,
            right: 20,
            child: Row(
              children: [
                CircleIconButton(
                  icon: Icons.arrow_back_rounded,
                  semanticLabel: 'Back to events',
                  background: Colors.white.withValues(alpha: 0.88),
                  onTap: () => navigateBack(context, fallback: '/events'),
                ),
                const Spacer(),
                CircleIconButton(
                  icon: Icons.ios_share_rounded,
                  semanticLabel: 'Share event',
                  iconSize: 18,
                  background: Colors.white.withValues(alpha: 0.88),
                  onTap: () => showAppSnack(
                    context,
                    'Event details ready to share',
                    icon: Icons.ios_share_rounded,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
              decoration: BoxDecoration(
                color: AppColors.bg.withValues(alpha: 0.96),
                border: const Border(top: BorderSide(color: Color(0xFFE8E8E5))),
              ),
              child: SafeArea(
                top: false,
                child: AppPrimaryButton(
                  label: _registered
                      ? 'You’re registered'
                      : 'Register for event',
                  icon: _registered
                      ? Icons.check_circle_rounded
                      : Icons.confirmation_number_rounded,
                  background: _registered
                      ? const Color(0xFF2F7B58)
                      : AppColors.darkPill,
                  onTap: _toggleRegistration,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailInfoRow extends StatelessWidget {
  const _DetailInfoRow({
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
          size: 38,
          iconSize: 17,
          background: const Color(0xFFFFE8DA),
          color: AppColors.accentDeep,
          radius: 12,
        ),
        const SizedBox(width: 11),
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
                style: appText(
                  size: 12,
                  weight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
