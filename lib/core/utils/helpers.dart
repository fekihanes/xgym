import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Helpers {
  static void showSnack(String title, String message) {
    Get.snackbar(title, message,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.black87,
        colorText: Colors.white);
  }

  static Future<void> wait(int seconds) async =>
      await Future.delayed(Duration(seconds: seconds));
}
