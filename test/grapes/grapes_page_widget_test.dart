import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:iza_egarcia_practico/view/pages/grapes_page.dart';
import 'package:iza_egarcia_practico/viewmodel/grapes_viewmodel.dart';
import 'package:iza_egarcia_practico/core/theme/app_theme.dart';

void main() {
  print('====================');
  print('Widget Tests - GrapesPage');
  print('====================\n');

  Widget _wrap(Widget child) {
    return ChangeNotifierProvider(
      create: (_) => GrapesViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: child,
      ),
    );
  }

  group('Grupo 1 - Widgets Correctos (Uvas)', () {
    testWidgets('Prueba 1 - Calcula y muestra Resultado', (WidgetTester tester) async {
      print('\nWidget Prueba 1: calcular resultado');

      // Build
      await tester.pumpWidget(_wrap(const GrapesPage()));
      await tester.pumpAndSettle();

      // Enter text
      // Precio: primer TextField
      await tester.enterText(find.byType(TextField).at(0), '2.00');
      // Kilos: segundo TextField
      await tester.enterText(find.byType(TextField).at(1), '10');

      // Tap calcular
      await tester.tap(find.text('Calcular'));
      await tester.pumpAndSettle();

      // Expect resultado
      expect(find.text('Resultado'), findsOneWidget);
      expect(find.textContaining('Precio final/kg'), findsOneWidget);
      expect(find.textContaining('Total'), findsOneWidget);

      print('Widget Prueba 1 pasada ');
    });

    testWidgets('Prueba 2 - Muestra Error si kilos = 0', (WidgetTester tester) async {
      print('\nWidget Prueba 2: error kilos 0');

      await tester.pumpWidget(_wrap(const GrapesPage()));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).at(0), '2.00');
      await tester.enterText(find.byType(TextField).at(1), '0');

      await tester.tap(find.text('Calcular'));
      await tester.pumpAndSettle();

      expect(find.text('Error'), findsOneWidget);
      expect(find.textContaining('kilos'), findsOneWidget);

      print('Widget Prueba 2 pasada ✅');
    });
  });
}
