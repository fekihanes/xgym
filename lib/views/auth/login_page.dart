import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:xgym/app/localization/localization_service.dart';
import 'package:xgym/customwidget/CustomButton.dart';
import 'package:xgym/customwidget/CustomInputField.dart';
import 'package:xgym/views/auth/auth_controller.dart';
import 'register_page.dart';
import 'reset_password_page.dart';
import 'package:xgym/app/theme/dark_theme.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final isButtonEnabled = false.obs;

    void updateButtonState() {
      isButtonEnabled.value = emailController.text.trim().isNotEmpty &&
          passwordController.text.trim().isNotEmpty;
    }

    emailController.addListener(updateButtonState);
    passwordController.addListener(updateButtonState);
    updateButtonState();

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
              _buildInputFields(context, emailController, passwordController),
              const SizedBox(height: 10),
              _buildForgotPasswordButton(context),
              const SizedBox(height: 20),
              _buildLoginButton(auth, emailController, passwordController,
                  isButtonEnabled, context),
              const SizedBox(height: 20),
              _buildSocialLogin(auth, context),
              const SizedBox(height: 20),
              _buildRegisterSection(context),
            ],
          ),
        ),
      ),
    );
  }

  /// --- HEADER (Nom de l’app + message de bienvenue)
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
          AppLocalizations.of(context)!.welcomeBack,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            color: DarkTheme.secondColor,
          ),
        ),
        Text(
          AppLocalizations.of(context)!.loginDescription,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: DarkTheme.secondColor,
          ),
        ),
      ],
    );
  }

  /// --- INPUTS (Email + mot de passe)
  Widget _buildInputFields(
      BuildContext context,
      TextEditingController emailController,
      TextEditingController passwordController) {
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
      ],
    );
  }

  /// --- MOT DE PASSE OUBLIÉ
  Widget _buildForgotPasswordButton(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () => Get.to(() => const ResetPasswordPage()),
        child: Text(
          AppLocalizations.of(context)!.forgotPassword,
          style: const TextStyle(
            color: DarkTheme.secondColor,
            decoration: TextDecoration.underline,
            decorationColor: DarkTheme.secondColor,
            decorationStyle: TextDecorationStyle.solid,
          ),
        ),
      ),
    );
  }

  /// --- BOUTON DE CONNEXION
  Widget _buildLoginButton(
      AuthController auth,
      TextEditingController emailController,
      TextEditingController passwordController,
      RxBool isButtonEnabled,
      BuildContext context) {
    return Obx(
      () => CustomButton(
        text: AppLocalizations.of(context)!.enterTheGym,
        onPressed: () => {
          if (isButtonEnabled.value)
            {
              isButtonEnabled.value = false,
              auth
                  .signIn(
                emailController.text.trim(),
                passwordController.text.trim(),
              )
                  .then((_) {
                Get.snackbar(
                  AppLocalizations.of(context)!.success,
                  AppLocalizations.of(context)!.success,
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: DarkTheme.mainColor,
                  colorText: Colors.white,
                  duration: const Duration(seconds: 2),
                );
                Get.offAllNamed('/home'); // Adjust route as needed
              }).catchError((e) {
                isButtonEnabled.value = true; // Re-enable on error
                Get.snackbar(
                  AppLocalizations.of(context)!.error,
                  e.toString().replaceFirst('Exception: ', ''),
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                  duration: const Duration(seconds: 3),
                );
              }),
            }else{
              Get.snackbar(
                AppLocalizations.of(context)!.error,
                AppLocalizations.of(context)!.error,
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.red,
                colorText: Colors.white,
                duration: const Duration(seconds: 3),
              ),
            }
        },
        isDisabled: !isButtonEnabled.value,
      ),
    );
  }

  /// --- CONNEXION VIA FOURNISSEURS (Google, Facebook, Apple)
  Widget _buildSocialLogin(AuthController auth, BuildContext context) {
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

  /// --- SECTION CRÉER UN COMPTE
  Widget _buildRegisterSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          AppLocalizations.of(context)!.noAccount,
          style: const TextStyle(color: DarkTheme.secondColor),
        ),
        TextButton(
          onPressed: () => Get.to(() => const RegisterPage()),
          child: Text(
            AppLocalizations.of(context)!.createAccount,
            style: const TextStyle(color: DarkTheme.mainColor),
          ),
        ),
      ],
    );
  }
}
