import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:iza_egarcia_practico/view/pages/palindrome_page.dart';
import 'package:iza_egarcia_practico/viewmodel/palindrome_viewmodel.dart';
import 'package:iza_egarcia_practico/core/theme/app_theme.dart';

void main() {
  print('====================');
  print('Widget Tests - PalindromePage');
  print('====================\n');

  Widget _wrap(Widget child) {
    return ChangeNotifierProvider(
      create: (_) => PalindromeViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: child,
      ),
    );
  }

  group('Grupo 1 - Widgets Correctos (Palíndromo)', () {
    testWidgets('Prueba 1 - "reconocer" muestra que SÍ es palíndroma', (WidgetTester tester) async {
      print('\nWidget Prueba 1: reconocer');

      await tester.pumpWidget(_wrap(const PalindromePage()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, 'reconocer');

      await tester.tap(find.text('Evaluar'));
      await tester.pumpAndSettle();

      expect(find.text('Resultado'), findsOneWidget);
      expect(find.textContaining('SÍ es palíndroma'), findsOneWidget);

      print('Widget Prueba 1 pasada ');
    });

    testWidgets('Prueba 2 - palabra vacía muestra Error', (WidgetTester tester) async {
      print('\nWidget Prueba 2: palabra vacía');

      await tester.pumpWidget(_wrap(const PalindromePage()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, '   ');
      await tester.tap(find.text('Evaluar'));
      await tester.pumpAndSettle();

      expect(find.text('Error'), findsOneWidget);
      expect(find.textContaining('Ingresa'), findsOneWidget);

      print('Widget Prueba 2 pasada ');
    });
  });
}
