import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_strings.dart';
import 'models/subscription_plan.dart';
import 'providers/language_controller.dart';
import 'providers/subscription_controller.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({
    super.key,
    this.showOnboarding = false,
    this.initialLanguage = AppLanguage.english,
    this.initialSubscription = SubscriptionStatus.free,
  });

  static const onboardingCompleteKey = 'onboarding_completed';

  final bool showOnboarding;
  final AppLanguage initialLanguage;
  final SubscriptionStatus initialSubscription;

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  late bool _showOnboarding = widget.showOnboarding;
  late final LanguageController _languageController =
      LanguageController(initialLanguage: widget.initialLanguage);
  late final SubscriptionController _subscriptionController =
      SubscriptionController(initialStatus: widget.initialSubscription);

  @override
  void dispose() {
    _languageController.dispose();
    _subscriptionController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    setState(() => _showOnboarding = false);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(RainWaterApp.onboardingCompleteKey, true);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const CalculatorScreen(),
      const HistoryScreen(),
      const GuideScreen(),
    ];

    return SubscriptionScope(
      controller: _subscriptionController,
      child: LanguageScope(
        controller: _languageController,
        child: Builder(
          builder: (context) {
            final strings = AppStrings.of(context);

            return MaterialApp(
              title: strings.appTitle,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: _themeMode,
              home: _showOnboarding
                  ? OnboardingScreen(onComplete: _completeOnboarding)
                  : Scaffold(
                      body: IndexedStack(
                        index: _selectedIndex,
                        children: destinations,
                      ),
                      bottomNavigationBar: NavigationBar(
                        selectedIndex: _selectedIndex,
                        onDestinationSelected: (index) =>
                            setState(() => _selectedIndex = index),
                        destinations: [
                          NavigationDestination(
                            icon: const Icon(Icons.home_outlined),
                            selectedIcon: const Icon(Icons.home),
                            label: strings.navHome,
                          ),
                          NavigationDestination(
                            icon: const Icon(Icons.calculate_outlined),
                            selectedIcon: const Icon(Icons.calculate),
                            label: strings.navCalculate,
                          ),
                          NavigationDestination(
                            icon: const Icon(Icons.history_outlined),
                            selectedIcon: const Icon(Icons.history),
                            label: strings.navHistory,
                          ),
                          NavigationDestination(
                            icon: const Icon(Icons.menu_book_outlined),
                            selectedIcon: const Icon(Icons.menu_book),
                            label: strings.navGuide,
                          ),
                        ],
                      ),
                    ),
            );
          },
        ),
      ),
    );
  }
}
