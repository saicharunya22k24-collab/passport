import 'package:material_ui/material_ui.dart';

import '../core/app_strings.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.calculatorTitle)),
      body: Center(child: Text(strings.calculatorBody)),
    );
  }
}
