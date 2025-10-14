import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xgym/views/auth/auth_controller.dart';
import 'package:xgym/views/auth/login_page.dart';
import 'package:xgym/views/home/home_page.dart';


class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();

    return Obx(() {
      if (auth.currentUser.value != null) {
        return const HomePage();
      } else {
        return const LoginPage();
      }
    });
  }
}
