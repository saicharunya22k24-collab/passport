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
}
