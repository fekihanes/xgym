import 'package:get/get.dart';
import 'package:flutter/material.dart';

class LanguageController extends GetxController {
  final locale = Rx<Locale>(Get.deviceLocale ?? const Locale('en'));

  @override
  void onInit() {
    super.onInit();
    // On met la langue du système dès le démarrage
    Get.updateLocale(locale.value);
  }

  void changeLanguage(String languageCode) {
    final newLocale = Locale(languageCode);
    locale.value = newLocale;
    Get.updateLocale(newLocale);
  }
}
