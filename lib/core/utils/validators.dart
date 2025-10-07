class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Email requis";
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return "Email invalide";
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.length < 6) return "Mot de passe trop court";
    return null;
  }
}
