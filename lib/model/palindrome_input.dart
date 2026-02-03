class PalindromeInput {
  final String word;

  const PalindromeInput({
    required this.word,
  });

  String get normalized => word.trim().toLowerCase();

  String? validate() {
    if (normalized.isEmpty) return 'Ingresa una palabra.';
    return null;
  }
}
