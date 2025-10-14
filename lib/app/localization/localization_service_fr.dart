import 'localization_service.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'X \nGym';

  @override
  String get welcomeBack => 'Bon retour ! \n Guerrier.';

  @override
  String get loginDescription => 'Veuillez vous connecter pour continuer';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get noAccount => 'Aucun compte pour le moment ?';

  @override
  String get enterTheGym => 'ENTRER DANS X GYM';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get registerDescription => 'Façonne ton corps. Crée ta légende.';

  @override
  String get signUp => 'REJOINS LE X GYM';

  @override
  String get agreeTerms => 'J’accepte les Termes et Conditions';

  @override
  String get orRegisterWith => 'Ou inscris-toi avec';

  @override
  String get alreadyHaveAccount => 'Tu as déjà un compte ?';

  @override
  String get verifyEmail => 'Vérifie ton e-mail pour confirmer ! 📧';

  @override
  String get success => 'Succès';

  @override
  String get error => 'Erreur';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mot de passe';

  @override
  String get resetPassword => 'Reinitialiser le mot de passe';

  @override
  String get resetPasswordDescription => 'Entrez votre e-mail pour recevoir un lien de réinitialisation du mot de passe';

  @override
  String get sendResetLink => 'Envoyer le lien de réinitialisation';

  @override
  String get resetEmailSent => 'Email de réinitialisation du mot de passe envoyé';

  @override
  String get backToLogin => 'Retour à la connexion';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get login => 'Connexion';
}
