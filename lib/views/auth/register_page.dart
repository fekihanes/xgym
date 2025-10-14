import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:xgym/app/localization/localization_service.dart';
import 'package:xgym/customwidget/CustomButton.dart';
import 'package:xgym/customwidget/CustomInputField.dart';
import 'package:xgym/views/auth/auth_controller.dart';
import 'package:xgym/app/theme/dark_theme.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    final agreeTerms = false.obs;

    void updateButtonState(RxBool isButtonEnabled) {
      isButtonEnabled.value = emailController.text.trim().isNotEmpty &&
          passwordController.text.trim().isNotEmpty &&
          confirmPasswordController.text.trim().isNotEmpty &&
          agreeTerms.value;
    }

    emailController.addListener(() => updateButtonState(agreeTerms));
    passwordController.addListener(() => updateButtonState(agreeTerms));
    confirmPasswordController.addListener(() => updateButtonState(agreeTerms));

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
              _buildInputFields(context, emailController, passwordController,
                  confirmPasswordController),
              const SizedBox(height: 16),
              _buildTermsCheckbox(context, agreeTerms),
              const SizedBox(height: 20),
              _buildRegisterButton(auth, emailController, passwordController,
                  confirmPasswordController, agreeTerms, context),
              const SizedBox(height: 20),
              _buildSocialRegister(auth, context),
              const SizedBox(height: 20),
              _buildLoginSection(context),
            ],
          ),
        ),
      ),
    );
  }

  /// --- HEADER (App Name + Registration Message)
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
          AppLocalizations.of(context)!.createAccount,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            color: DarkTheme.secondColor,
          ),
        ),
        Text(
          AppLocalizations.of(context)!.registerDescription,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: DarkTheme.secondColor,
          ),
        ),
      ],
    );
  }

  /// --- INPUTS (Email + Password + Confirm Password)
  Widget _buildInputFields(
      BuildContext context,
      TextEditingController emailController,
      TextEditingController passwordController,
      TextEditingController confirmPasswordController) {
    return Column(
      children: [
        CustomInputField(
          labelText: AppLocalizations.of(context)!.email,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          icon: Icons.email,
        ),
        const SizedBox(height: 16),
        CustomInputField(
          labelText: AppLocalizations.of(context)!.password,
          controller: passwordController,
          obscureText: true,
          icon: Icons.lock,
        ),
        const SizedBox(height: 16),
        CustomInputField(
          labelText: AppLocalizations.of(context)!.confirmPassword,
          controller: confirmPasswordController,
          obscureText: true,
          icon: Icons.lock,
        ),
      ],
    );
  }

  /// --- TERMS AND CONDITIONS CHECKBOX
  Widget _buildTermsCheckbox(BuildContext context, RxBool agreeTerms) {
    return Obx(
      () => Row(
        children: [
          Checkbox(
            value: agreeTerms.value,
            onChanged: (value) {
              agreeTerms.value = value ?? false;
            },
            activeColor: DarkTheme.mainColor,
            checkColor: Colors.white,
          ),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.agreeTerms,
              style: const TextStyle(
                color: DarkTheme.secondColor,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// --- REGISTER BUTTON
  Widget _buildRegisterButton(
      AuthController auth,
      TextEditingController emailController,
      TextEditingController passwordController,
      TextEditingController confirmPasswordController,
      RxBool agreeTerms,
      BuildContext context) {
    return Obx(
      () => CustomButton(
        text: AppLocalizations.of(context)!.signUp,
        onPressed: () {
          if (!agreeTerms.value &&
              (passwordController.text.trim() ==
                  confirmPasswordController.text.trim())) return;
          // Wrap async logic in a synchronous function
          Future<void>(() async {
            try {
              await auth.signUp(
                emailController.text.trim(),
                passwordController.text.trim(),
              );
              Get.snackbar(
                AppLocalizations.of(context)!.success,
                AppLocalizations.of(context)!.verifyEmail,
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
          });
        },
        isDisabled:
            !agreeTerms.value, // Assuming CustomButton supports isDisabled
      ),
    );
  }

  /// --- SOCIAL REGISTRATION (Google, Facebook, Apple)
  Widget _buildSocialRegister(AuthController auth, BuildContext context) {
    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.orRegisterWith,
          textAlign: TextAlign.center,
          style: const TextStyle(color: DarkTheme.secondColor),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: Image.network(
                'http://pngimg.com/uploads/google/google_PNG19635.png',
                width: 40,
                height: 40,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.email, size: 40, color: DarkTheme.secondColor),
              ),
              onPressed: () => auth.signInWithProvider(OAuthProvider.google),
            ),
            IconButton(
              icon: const Icon(Icons.facebook, size: 40, color: Colors.blue),
              onPressed: () => auth.signInWithProvider(OAuthProvider.facebook),
            ),
            IconButton(
              icon: const Icon(Icons.apple, size: 40, color: Colors.white),
              onPressed: () => auth.signInWithProvider(OAuthProvider.apple),
            ),
          ],
        ),
      ],
    );
  }

  /// --- LOGIN SECTION
  Widget _buildLoginSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          AppLocalizations.of(context)!.alreadyHaveAccount,
          style: const TextStyle(color: DarkTheme.secondColor),
        ),
        TextButton(
          onPressed: () => Get.toNamed('/login'),
          child: Text(
            AppLocalizations.of(context)!.login,
            style: const TextStyle(color: DarkTheme.mainColor),
          ),
        ),
      ],
    );
  }
}
