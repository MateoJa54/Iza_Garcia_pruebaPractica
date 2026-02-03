import 'package:flutter/material.dart';

import '../../view/pages/grapes_page.dart';
import '../../view/pages/palindrome_page.dart';

class AppRoutes {
  static const String grapes = '/grapes';
  static const String palindrome = '/palindrome';

  static Map<String, WidgetBuilder> get routes => {
        grapes: (_) => const GrapesPage(),
        palindrome: (_) => const PalindromePage(),
      };
}
