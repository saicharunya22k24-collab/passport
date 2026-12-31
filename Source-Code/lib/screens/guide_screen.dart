import 'package:material_ui/material_ui.dart';

import '../core/app_strings.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.waterGuideTitle)),
      body: Center(child: Text(strings.harvestingTips)),
    );
  }
}
