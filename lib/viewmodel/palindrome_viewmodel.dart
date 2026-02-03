import 'package:flutter/foundation.dart';

import '../model/palindrome_input.dart';
import '../model/palindrome_result.dart';

class PalindromeViewModel extends ChangeNotifier {
  PalindromeResult? _result;
  String? _error;

  PalindromeResult? get result => _result;
  String? get error => _error;

  void clear() {
    _result = null;
    _error = null;
    notifyListeners();
  }

  // Evalúa si una palabra es palíndroma.
  void evaluate(PalindromeInput input) {
    _result = null;
    _error = null;

    final validationError = input.validate();
    if (validationError != null) {
      _error = validationError;
      notifyListeners();
      return;
    }

    final text = input.normalized;

    // si solo tiene 1 letra
    if (text.length == 1) {
      _result = const PalindromeResult(
        isPalindrome: true,
        message: 'Es palíndroma (una sola letra).',
      );
      notifyListeners();
      return;
    }

    // Ciclo: comparar extremos
    bool isPalindrome = true;
    for (int i = 0; i < text.length ~/ 2; i++) {
      final left = text[i];
      final right = text[text.length - 1 - i];

      if (left != right) {
        isPalindrome = false;
        break; 
      }
    }

    final message = isPalindrome
        ? '"${input.word.trim()}" SÍ es palíndroma.'
        : '"${input.word.trim()}" NO es palíndroma.';

    _result = PalindromeResult(
      isPalindrome: isPalindrome,
      message: message,
    );

    notifyListeners();
  }
}
