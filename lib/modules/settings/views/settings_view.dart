import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';
import '../widgets/theme_switch.dart';

class SettingsView extends GetView<SettingsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Paramètres')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ThemeSwitch(),
            // const SizedBox(height: 16),
            // Obx(() => DropdownButton<String>(
            //   value: controller.currentLanguage.value,
            //   items: const [
            //     DropdownMenuItem(value: 'fr', child: Text('Français')),
            //     DropdownMenuItem(value: 'en', child: Text('English')),
            //   ],
            //   onChanged: (){},
            // )),
          ],
        ),
      ),
    );
  }
}
