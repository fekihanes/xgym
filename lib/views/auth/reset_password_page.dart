import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xgym/app/localization/localization_service.dart';
import 'package:xgym/customwidget/CustomButton.dart';
import 'package:xgym/customwidget/CustomInputField.dart';
import 'package:xgym/views/auth/auth_controller.dart';
import 'package:xgym/app/theme/dark_theme.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final emailController = TextEditingController();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              DarkTheme.backgroundColorLeft,
              DarkTheme.backgroundColorRight,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const SizedBox(height: 40),
              _buildHeader(context),
              const SizedBox(height: 30),
              _buildInputField(context, emailController),
              const SizedBox(height: 20),
              _buildResetButton(auth, emailController, context),
              const SizedBox(height: 20),
              _buildBackToLoginSection(context),
            ],
          ),
        ),
      ),
    );
  }

  /// --- HEADER (App Name + Reset Password Message)
  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.appName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: DarkTheme.mainColor,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          AppLocalizations.of(context)!.resetPassword,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            color: DarkTheme.secondColor,
          ),
        ),
        Text(
          AppLocalizations.of(context)!.resetPasswordDescription,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: DarkTheme.secondColor,
          ),
        ),
      ],
    );
  }

  /// --- INPUT (Email)
  Widget _buildInputField(BuildContext context, TextEditingController emailController) {
    return CustomInputField(
      labelText: AppLocalizations.of(context)!.email,
      controller: emailController,
    );
  }

  /// --- RESET BUTTON
  Widget _buildResetButton(
      AuthController auth, TextEditingController emailController, BuildContext context) {
    return CustomButton(
      text: AppLocalizations.of(context)!.sendResetLink,
      onPressed: () async {
        try {
          await auth.resetPassword(emailController.text.trim());
          Get.snackbar(
            AppLocalizations.of(context)!.success,
            AppLocalizations.of(context)!.resetEmailSent,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: DarkTheme.mainColor,
            colorText: Colors.white,
          );
          Get.back();
        } catch (e) {
          Get.snackbar(
            AppLocalizations.of(context)!.error,
            e.toString(),
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      }, isDisabled: emailController.text.isEmpty, // Assuming CustomButton supports isDisabled
    );
  }

  /// --- BACK TO LOGIN SECTION
  Widget _buildBackToLoginSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          AppLocalizations.of(context)!.backToLogin,
          style: const TextStyle(color: DarkTheme.secondColor),
        ),
        TextButton(
          onPressed: () => Get.back(),
          child: Text(
            AppLocalizations.of(context)!.login,
            style: const TextStyle(color: DarkTheme.mainColor),
          ),
        ),
      ],
    );
  }
}