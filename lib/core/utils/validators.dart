class Validators {
  static double safeDouble(String text) {
    return double.tryParse(text.trim()) ?? 0.0;
  }

  static int safeInt(String text) {
    return int.tryParse(text.trim()) ?? 0;
  }

  static String? requiredText(String text, {String message = 'Campo requerido'}) {
    if (text.trim().isEmpty) return message;
    return null;
  }
}
