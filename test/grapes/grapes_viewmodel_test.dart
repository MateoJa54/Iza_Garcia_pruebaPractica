import 'package:flutter_test/flutter_test.dart';

import 'package:iza_egarcia_practico/viewmodel/grapes_viewmodel.dart';
import 'package:iza_egarcia_practico/model/grape_input.dart';

void main() {
  final vm = GrapesViewModel();

  print('====================');
  print('Pruebas Unitarias - GrapesViewModel');
  print('====================\n');

  group('Grupo 1 - pruebas Correctas (Uvas)', () {
    test('Prueba 1 - Tipo A, tamaño 1: +0.20 y total con ciclo', () {
      print('\nPrueba 1: Tipo A, tamaño 1');

      // Arrange
      final input = GrapeInput(
        priceInitial: 3.50,
        type: 'A',
        size: 2,
        kilos: 5,
      );
      print('Datos: precio=3.50, tipo=A, tamaño=2, kilos=5');

      // Act
      vm.calculate(input);

      // Assert
      expect(vm.error, isNull, reason: 'No debe haber error');
      expect(vm.result, isNotNull, reason: 'Debe existir resultado');
      expect(vm.result!.finalPricePerKilo, closeTo(3.80, 0.001),
          reason: 'Precio final debe ser 3.50 + 0.30 = 3.80');
      expect(vm.result!.total, closeTo(19.00, 0.001),
          reason: 'Total debe ser 3.80 * 5 = 19.00');

      print('Resultado: final/kg=${vm.result!.finalPricePerKilo} total=${vm.result!.total}');
      print('Prueba 1 pasada ');
    });

    test('Prueba 2 - Tipo B, tamaño 2: -0.50', () {
      print('\nPrueba 2: Tipo B, tamaño 2');

      // Arrange
      final input = GrapeInput(
        priceInitial: 3.00,
        type: 'B',
        size: 2,
        kilos: 4,
      );
      print('Datos: precio=3.00, tipo=B, tamaño=2, kilos=4');

      // Act
      vm.calculate(input);

      // Assert
      expect(vm.error, isNull);
      expect(vm.result, isNotNull);
      expect(vm.result!.finalPricePerKilo, closeTo(2.50, 0.001),
          reason: 'Precio final debe ser 3.00 - 0.50 = 2.50');
      expect(vm.result!.total, closeTo(10.00, 0.001),
          reason: 'Total debe ser 2.50 * 4 = 10.00');

      print('Resultado: final/kg=${vm.result!.finalPricePerKilo} total=${vm.result!.total}');
      print('Prueba 2 pasada ');
    });
  });

  group('Grupo 2 - Pruebas negativas (Uvas)', () {
    test('Prueba 3 - Error cuando kilos <= 0', () {
      print('\nPrueba 3 (negativa): kilos inválidos');

      // Arrange
      final input = GrapeInput(
        priceInitial: 2.00,
        type: 'A',
        size: 1,
        kilos: 0,
      );
      print('Datos: precio=2.00, tipo=A, tamaño=1, kilos=0');

      // Act
      vm.calculate(input);

      // Assert
      expect(vm.result, isNull, reason: 'No debe producir resultado');
      expect(vm.error, isNotNull, reason: 'Debe producir un error');
      expect(vm.error, contains('kilos'), reason: 'El error debe mencionar kilos');

      print('Error obtenido: ${vm.error}');
      print('Prueba 3 pasada ');
    });
  });
}
