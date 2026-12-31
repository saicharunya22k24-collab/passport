import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'providers/language_controller.dart';
import 'providers/subscription_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final completed = prefs.getBool(RainWaterApp.onboardingCompleteKey) ?? false;
  final savedLanguage = await LanguageController.loadSavedLanguage();
  final savedSubscription = await SubscriptionController.loadSavedStatus();
  runApp(
    RainWaterApp(
      showOnboarding: !completed,
      initialLanguage: savedLanguage,
      initialSubscription: savedSubscription,
    ),
  );
}
