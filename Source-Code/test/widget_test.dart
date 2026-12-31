import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: false));
    expect(find.text('RainWater'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('Onboarding walks through all 3 slides with Next and Get Started',
      (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: true));

    // Slide 1
    expect(find.text('Capture Every Drop'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Slide 2
    expect(find.text('Size Your Tank Right'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Slide 3
    expect(find.text('Track & Learn Anywhere'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    // Enters app shell
    expect(find.text('Calculate'), findsOneWidget);
  });

  testWidgets('Onboarding Skip enters app shell immediately', (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: true));

    expect(find.text('Capture Every Drop'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Calculate'), findsOneWidget);
  });

  testWidgets('Language picker switches UI between English, Tamil, and Hindi',
      (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: false));

    // Open language picker from dashboard
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Language'), findsOneWidget);
    await tester.tap(find.text('தமிழ்'));
    await tester.pumpAndSettle();

    expect(find.text('மழைநீர்'), findsOneWidget);
    expect(find.text('TA'), findsOneWidget);

    // Switch to Hindi
    await tester.tap(find.text('TA'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('हिन्दी'));
    await tester.pumpAndSettle();

    expect(find.text('वर्षाजल'), findsOneWidget);
    expect(find.text('HI'), findsOneWidget);
  });

  testWidgets('Premium subscription purchase flow activates Pro plan',
      (tester) async {
    await tester.pumpWidget(const RainWaterApp(showOnboarding: false));

    // Open subscription screen from dashboard PRO chip
    await tester.tap(find.text('PRO'));
    await tester.pumpAndSettle();

    expect(find.text('RainWater Pro'), findsOneWidget);
    expect(find.text('Yearly'), findsOneWidget);
    expect(find.text('Monthly'), findsOneWidget);

    // Trigger checkout sheet and confirm demo purchase
    await tester.tap(find.text('Subscribe Now'));
    await tester.pumpAndSettle();

    expect(find.text('Confirm Subscription'), findsOneWidget);
    await tester.tap(find.text('Confirm & Activate Pro'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Current Plan Active'), findsOneWidget);
  });
}
