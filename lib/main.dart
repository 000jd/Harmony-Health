import 'package:flutter/material.dart';

import 'data/app_data.dart';
import 'screens/billing_screens.dart';
import 'screens/chat_screen.dart';
import 'screens/claims_screen.dart';
import 'screens/ecards_screen.dart';
import 'screens/events_screens.dart';
import 'screens/home_screen.dart';
import 'screens/hospital_detail_screen.dart';
import 'screens/hospitals_screen.dart';
import 'screens/rewards_more_screens.dart';
import 'screens/teleconsult_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/common_widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const HarmonyHealthApp());
}

class HarmonyHealthApp extends StatelessWidget {
  const HarmonyHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Harmony Health',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      scrollBehavior: const AppScrollBehavior(),
      onGenerateRoute: AppRouter.onGenerateRoute,
      builder: (context, child) => _AppFrame(child: child ?? const SizedBox()),
    );
  }
}

class _AppFrame extends StatelessWidget {
  const _AppFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = MediaQuery.sizeOf(context);
        final padding = MediaQuery.paddingOf(context);
        if (constraints.maxWidth <= 520) {
          return ColoredBox(color: AppColors.bg, child: child);
        }
        return ColoredBox(
          color: const Color(0xFFE7E5E1),
          child: Center(
            child: Container(
              width: 430,
              height: constraints.maxHeight,
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color: AppColors.bg,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 60,
                    offset: const Offset(0, 24),
                  ),
                ],
              ),
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  size: Size(430, size.height),
                  padding: padding.copyWith(left: 0, right: 0),
                  viewPadding: padding.copyWith(left: 0, right: 0),
                  viewInsets: padding.copyWith(left: 0, right: 0),
                ),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index;
  static const _pages = [HomePage(), ClaimsPage(), RewardsPage(), MorePage()];

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, _pages.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
      ),
    );
  }
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? '/');
    final segments = uri.pathSegments.where((part) => part.isNotEmpty).toList();
    final Widget page = _pageFor(uri, segments);

    return AppPageRoute<void>(settings: settings, builder: (_) => page);
  }

  static Widget _pageFor(Uri uri, List<String> segments) {
    if (segments.isEmpty) return const MainShell(initialIndex: 0);
    final first = segments.first;

    switch (first) {
      case 'claims':
        return const MainShell(initialIndex: 1);
      case 'rewards':
        return const MainShell(initialIndex: 2);
      case 'more':
        return const MainShell(initialIndex: 3);
      case 'hospitals':
        final mode = hospitalViewModeFromName(uri.queryParameters['view']);
        if (segments.length >= 2) {
          final hospital = AppData.hospitals
              .where((item) => item.id == segments[1])
              .firstOrNull;
          if (hospital != null) {
            return HospitalDetailScreen(hospital: hospital, viewMode: mode);
          }
        }
        return HospitalsScreen(initialMode: mode);
      case 'premium':
        return const PremiumScreen();
      case 'statements':
        return const StatementsScreen();
      case 'top-up':
        return const TopUpScreen();
      case 'teleconsult':
        return const TeleconsultScreen();
      case 'chat':
        return const ChatScreen();
      case 'events':
        if (segments.length >= 2) {
          final event = AppData.events
              .where((item) => item.id == segments[1])
              .firstOrNull;
          if (event != null) return EventDetailScreen(event: event);
        }
        return const EventsScreen();
      case 'ecards':
        return ECardsScreen(initialCardId: uri.queryParameters['id']);
      default:
        return const MainShell(initialIndex: 0);
    }
  }
}
