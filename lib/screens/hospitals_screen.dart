import 'package:flutter/material.dart';

import '../data/app_data.dart';
import '../models/app_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/map_background.dart';

enum HospitalViewMode { map, list }

HospitalViewMode hospitalViewModeFromName(String? value) {
  return value == 'map' ? HospitalViewMode.map : HospitalViewMode.list;
}

({Color background, Color foreground}) hospitalCategoryColors(String category) {
  return switch (category) {
    'Dental & Oral Health' => (
      background: const Color(0xFFF6C9C5),
      foreground: const Color(0xFF7A2D2D),
    ),
    'Mental & Behavioral Health' => (
      background: const Color(0xFFE5E4E2),
      foreground: const Color(0xFF434348),
    ),
    'Women’s Health' => (
      background: const Color(0xFFF6D4C3),
      foreground: const Color(0xFF783B22),
    ),
    'Pediatrics & Family Care' => (
      background: const Color(0xFFD7E5EC),
      foreground: const Color(0xFF2C556A),
    ),
    _ => (background: AppColors.chipBg, foreground: AppColors.chipText),
  };
}

class HospitalsScreen extends StatefulWidget {
  const HospitalsScreen({super.key, this.initialMode = HospitalViewMode.list});

  final HospitalViewMode initialMode;

  @override
  State<HospitalsScreen> createState() => _HospitalsScreenState();
}

class _HospitalsScreenState extends State<HospitalsScreen> {
  late HospitalViewMode _mode;

  @override
  void initState() {
    super.initState();
    _mode = widget.initialMode;
  }

  void _goBack() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      navigator.pushReplacementNamed('/');
    }
  }

  void _openHospital(int index) {
    final hospital = AppData.hospitals[index];
    Navigator.of(context).pushNamed('/hospitals/${hospital.id}');
  }

  @override
  Widget build(BuildContext context) {
    final isList = _mode == HospitalViewMode.list;
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F0EC),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final h = constraints.maxHeight;
          final cardTop = h * 0.625;
          return Stack(
            children: [
              Positioned.fill(
                child: MapBackground(
                  variant: isList ? MapVariant.split : MapVariant.map,
                  onMarkerTap: _openHospital,
                ),
              ),
              if (isList)
                Positioned(
                  top: cardTop,
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                    itemCount: AppData.hospitals.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final hospital = AppData.hospitals[index];
                      return _HospitalListCard(
                        hospital: hospital,
                        onTap: () => _openHospital(index),
                      );
                    },
                  ),
                ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 144,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFFF6F5F2).withValues(alpha: 0.88),
                          const Color(0xFFF6F5F2).withValues(alpha: 0.38),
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
                  mode: _mode,
                  onBack: _goBack,
                  onModeChanged: (mode) => setState(() => _mode = mode),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class HospitalsHeader extends StatelessWidget {
  const HospitalsHeader({
    super.key,
    required this.mode,
    required this.onBack,
    required this.onModeChanged,
  });

  final HospitalViewMode mode;
  final VoidCallback onBack;
  final ValueChanged<HospitalViewMode> onModeChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleIconButton(
          icon: Icons.arrow_back_rounded,
          semanticLabel: 'Back',
          onTap: onBack,
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Text(
            'Hospitals',
            style: appText(
              size: 18.5,
              weight: FontWeight.w700,
              letterSpacing: -0.35,
            ),
          ),
        ),
        _HospitalViewToggle(mode: mode, onChanged: onModeChanged),
      ],
    );
  }
}

class _HospitalViewToggle extends StatelessWidget {
  const _HospitalViewToggle({required this.mode, required this.onChanged});

  final HospitalViewMode mode;
  final ValueChanged<HospitalViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 46,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFDFDEDA).withValues(alpha: 0.74),
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: Colors.white.withValues(alpha: 0.7)),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.07),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          _ToggleSegment(
            icon: Icons.map_rounded,
            selected: mode == HospitalViewMode.map,
            semanticLabel: 'Map view',
            onTap: () => onChanged(HospitalViewMode.map),
          ),
          _ToggleSegment(
            icon: Icons.notes_rounded,
            selected: mode == HospitalViewMode.list,
            semanticLabel: 'List view',
            onTap: () => onChanged(HospitalViewMode.list),
          ),
        ],
      ),
    );
  }
}

class _ToggleSegment extends StatelessWidget {
  const _ToggleSegment({
    required this.icon,
    required this.selected,
    required this.onTap,
    required this.semanticLabel,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Pressable(
        onTap: onTap,
        semanticLabel: semanticLabel,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            shape: BoxShape.circle,
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.ink.withValues(alpha: 0.09),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 19.5,
            color: selected ? AppColors.ink : const Color(0xFF6C6C70),
          ),
        ),
      ),
    );
  }
}

class _HospitalListCard extends StatelessWidget {
  const _HospitalListCard({required this.hospital, required this.onTap});

  final Hospital hospital;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final categoryColors = hospitalCategoryColors(hospital.category);
    return Pressable(
      onTap: onTap,
      semanticLabel: hospital.name,
      scale: 0.985,
      child: Container(
        height: 108,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.93),
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: Colors.white.withValues(alpha: 0.95)),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.09),
              blurRadius: 26,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(19),
              child: SizedBox(
                width: 84,
                height: 84,
                child: Image.asset(
                  hospital.thumbnail,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CategoryChip(
                    label: hospital.category,
                    height: 21,
                    fontSize: 9.6,
                    background: categoryColors.background,
                    foreground: categoryColors.foreground,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    hospital.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: appText(
                      size: 14.3,
                      weight: FontWeight.w700,
                      letterSpacing: -0.2,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        size: 13,
                        color: Color(0xFFA0A0A4),
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          '${hospital.address} (${hospital.distance})',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: appText(
                            size: 11,
                            weight: FontWeight.w500,
                            color: const Color(0xFF85858A),
                            height: 1.2,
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
