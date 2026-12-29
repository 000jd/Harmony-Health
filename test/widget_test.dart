import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:harmony_health/main.dart';

Future<void> loadAppFonts() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$weight.ttf'));
  }
  await loader.load();
}

Future<void> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const HarmonyHealthApp());
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAppFonts);

  testWidgets('home screen renders the reference content', (tester) async {
    await pumpApp(tester);

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Willie Schulist'), findsWidgets);
    expect(find.text('You have 2 claims in progress'), findsOneWidget);
    expect(find.text('3 Upcoming Premiums'), findsOneWidget);
    expect(find.text('\$2,322.98'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Payment'), findsOneWidget);
    expect(find.text('Events'), findsOneWidget);
  });

  testWidgets('home bottom navigation switches between tabs', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.bySemanticsLabel('Claims tab'));
    await tester.pumpAndSettle();
    expect(
      find.text('Track reimbursements and claim progress.'),
      findsOneWidget,
    );

    await tester.tap(find.bySemanticsLabel('Rewards tab'));
    await tester.pumpAndSettle();
    expect(find.text('Healthy habits, thoughtful perks.'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('More tab'));
    await tester.pumpAndSettle();
    expect(find.text('Manage your account and preferences.'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Home tab'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('hospitals flow toggles views and opens detail', (tester) async {
    await pumpApp(tester);

    await tester.scrollUntilVisible(
      find.bySemanticsLabel('Hospitals'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.bySemanticsLabel('Hospitals'));
    await tester.pumpAndSettle();

    expect(find.text('Hospitals'), findsOneWidget);
    expect(find.text('Harmony General Hospital'), findsWidgets);

    await tester.tap(find.bySemanticsLabel('Map view'));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.bySemanticsLabel('List view'), findsOneWidget);
    expect(find.text('Harmony General Hospital'), findsNothing);

    await tester.tap(find.bySemanticsLabel('List view'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Harmony General Hospital').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.text('Direction'), findsOneWidget);
    expect(find.text('Open  ·  Close at 23:30'), findsOneWidget);
  });

  testWidgets('premium payment updates the remaining balance', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.bySemanticsLabel('View Premium'));
    await tester.pumpAndSettle();
    expect(find.text('Upcoming Premiums'), findsOneWidget);

    await tester.tap(find.text('Pay \$2,322.98'));
    await tester.pumpAndSettle();
    expect(find.text('Secure payment'), findsOneWidget);

    await tester.tap(find.text('Pay \$2,322.98').last);
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    expect(find.text('All caught up'), findsOneWidget);
    expect(find.text('\$0.00'), findsOneWidget);
  });

  testWidgets('claims detail and filter chips work', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('You have 2 claims in progress'));
    await tester.pumpAndSettle();
    expect(find.text('All claims'), findsOneWidget);
    expect(find.text('Orthopedic Consultation'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Filter: Approved'));
    await tester.pumpAndSettle();
    expect(find.text('Approved'), findsWidgets);
    expect(find.text('Lab Diagnostics Panel'), findsOneWidget);
    expect(find.text('Orthopedic Consultation'), findsNothing);
  });

  testWidgets('teleconsult launches and ends a video call', (tester) async {
    await pumpApp(tester);

    await tester.scrollUntilVisible(
      find.bySemanticsLabel('Teleconsult'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.bySemanticsLabel('Teleconsult'));
    await tester.pumpAndSettle();

    expect(find.text('Join Consultation'), findsOneWidget);
    await tester.tap(find.text('Join Consultation'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Connecting to Dr. Emily Carter…'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Connected · Your consultation is live'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('End call'));
    await tester.pumpAndSettle();
    expect(find.text('Consultation ended · Visit notes saved'), findsOneWidget);
  });

  testWidgets('doctor chat sends a message and receives a reply', (
    tester,
  ) async {
    await pumpApp(tester);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, -260));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Chat with Doctor'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Book a lab test'));
    await tester.pump(const Duration(milliseconds: 1100));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('added a lab test booking option'),
      findsOneWidget,
    );
  });

  testWidgets('primary feature screens render cleanly', (tester) async {
    await pumpApp(tester);
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );

    final routes = <String, String>{
      '/events': 'How Gamification is Reshaping the Insurance Industry',
      '/ecards': 'Card details',
      '/statements': 'Available statements',
      '/top-up': 'Harmony Wallet',
      '/teleconsult': 'Join Consultation',
      '/chat': 'Chat with Doctor',
    };

    for (final entry in routes.entries) {
      navigator.pushNamed(entry.key);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();
      expect(find.text(entry.value), findsWidgets, reason: entry.key);
      expect(tester.takeException(), isNull, reason: entry.key);
      navigator.pop();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();
    }

    navigator.pushNamed('/hospitals?view=map');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.text('Hospitals'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('rewards redemption updates points and status', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.bySemanticsLabel('Rewards tab'));
    await tester.pumpAndSettle();

    expect(find.text('2,480'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Redeem Harmony Wellness Kit'));
    await tester.pumpAndSettle();

    expect(find.text('1,280'), findsOneWidget);
    expect(find.text('Redeemed'), findsOneWidget);
    expect(
      find.textContaining('Harmony Wellness Kit redeemed'),
      findsOneWidget,
    );
  });

  testWidgets('more page sheets and notification switch work', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.bySemanticsLabel('More tab'));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Insurance policy'));
    await tester.pumpAndSettle();
    expect(find.text('Policy number'), findsOneWidget);
    expect(find.text('HMO-8827-4410'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Payment methods'));
    await tester.pumpAndSettle();
    expect(find.text('•••• 4821 · Default'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Help & Support'));
    await tester.pumpAndSettle();
    expect(find.text('Call member support'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Notifications paused'), findsOneWidget);
  });

  testWidgets('e-Cards copy and swipe work', (tester) async {
    await pumpApp(tester);
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.pushNamed('/ecards');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Copy card number'));
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 30)),
    );
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Card number copied'), findsOneWidget);

    await tester.drag(find.byType(PageView), const Offset(-320, 0));
    await tester.pumpAndSettle();
    expect(find.text('HI1418872904-GR'), findsWidgets);
    expect(find.text('Harmony Dental Network'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Add to Wallet'));
    await tester.pumpAndSettle();
    expect(
      find.text('Dental Plus e-Card added to your wallet'),
      findsOneWidget,
    );
  });

  testWidgets('top-up flow updates wallet balance', (tester) async {
    await pumpApp(tester);
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.pushNamed('/top-up');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    expect(find.text('\$1,240.00'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Add \$250.00'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add \$250.00 to wallet'));
    await tester.pumpAndSettle();
    expect(find.text('Secure payment'), findsOneWidget);

    await tester.tap(find.text('Add \$250.00'));
    await tester.pump(const Duration(milliseconds: 950));
    await tester.pumpAndSettle();
    expect(find.text('\$1,490.00'), findsOneWidget);
    expect(find.text('Wallet topped up by \$250.00'), findsOneWidget);
  });

  testWidgets('event registration and claim actions work', (tester) async {
    await pumpApp(tester);
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.pushNamed('/events/gamification-insurance');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Register for event'));
    await tester.pumpAndSettle();
    expect(find.text('You’re registered'), findsOneWidget);
    expect(find.textContaining('You’re registered for'), findsOneWidget);

    navigator.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();
    await tester.tap(find.text('You have 2 claims in progress'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Annual Wellness Visit'));
    await tester.pumpAndSettle();
    expect(find.text('Upload receipt'), findsOneWidget);
    await tester.tap(find.text('Upload receipt'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Receipt uploaded'), findsOneWidget);
  });

  testWidgets('hospital detail overlays work', (tester) async {
    await pumpApp(tester);
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.pushNamed('/hospitals/harmony-general');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));

    await tester.tap(find.bySemanticsLabel('Direction'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Start navigation'), findsOneWidget);
    await tester.tap(find.text('Start navigation'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 650));
    expect(find.textContaining('Navigation started to'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Call hospital'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Call Harmony General Hospital?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.bySemanticsLabel('More options'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Save to favourites'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.textContaining('Saved to your favourite hospitals'),
      findsOneWidget,
    );
  });

  testWidgets('chat text input sends a message and gets a reply', (
    tester,
  ) async {
    await pumpApp(tester);
    final navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.pushNamed('/chat');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'I will book a lab test');
    await tester.tap(find.bySemanticsLabel('Send message'));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text('I will book a lab test'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('added a lab test booking option'),
      findsOneWidget,
    );
  });
}
