import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:xgym/app/theme/dark_theme.dart';
import 'package:get_storage/get_storage.dart';
import '../app/theme/light_theme.dart';


class ThemeController extends GetxController {
  final _box = GetStorage();
  final _isDark = false.obs;

  bool get isDark => _isDark.value;
  ThemeData get currentTheme => _isDark.value ? DarkTheme.theme : LightTheme.theme;

  @override
  void onInit() {
    super.onInit();
    _isDark.value = _box.read('isDarkMode') ?? false;
  }

  void toggleTheme() {
    _isDark.value = !_isDark.value;
    _box.write('isDarkMode', _isDark.value);
    Get.changeTheme(currentTheme);
  }
}
