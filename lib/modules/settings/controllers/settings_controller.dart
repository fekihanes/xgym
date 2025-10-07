import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SettingsController extends GetxController {
  var isDarkMode = false.obs;
  var currentLanguage = 'fr'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    isDarkMode.value = prefs.getBool('isDarkMode') ?? false;
    currentLanguage.value = prefs.getString('language') ?? 'fr';
  }

}
