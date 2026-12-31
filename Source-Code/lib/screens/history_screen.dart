import 'package:material_ui/material_ui.dart';

import '../core/app_strings.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.navHistory)),
      body: Center(child: Text(strings.noSavedCalculations)),
    );
  }
}
