import 'package:flutter_test/flutter_test.dart';

import 'package:iza_egarcia_practico/viewmodel/palindrome_viewmodel.dart';
import 'package:iza_egarcia_practico/model/palindrome_input.dart';

void main() {
  final vm = PalindromeViewModel();

  print('====================');
  print('Pruebas Unitarias - PalindromeViewModel');
  print('====================\n');

  group('Grupo 1 - pruebas Correctas (Palíndromo)', () {
    test('Prueba 1 - "reconocer" es palíndroma', () {
      print('\nPrueba 1: reconocer');

      // Arrange
      final input = PalindromeInput(word: 'reconocer');
      print('Entrada: reconocer');

      // Act
      vm.evaluate(input);

      // Assert
      expect(vm.error, isNull);
      expect(vm.result, isNotNull);
      expect(vm.result!.isPalindrome, isTrue, reason: 'Debe ser palíndroma');

      print('Resultado: ${vm.result!.message}');
      print('Prueba 1 pasada ');
    });

    test('Prueba 2 - "hola" NO es palíndroma', () {
      print('\nPrueba 2: hola');

      // Arrange
      final input = PalindromeInput(word: 'hola');
      print('Entrada: hola');

      // Act
      vm.evaluate(input);

      // Assert
      expect(vm.error, isNull);
      expect(vm.result, isNotNull);
      expect(vm.result!.isPalindrome, isFalse, reason: 'No debe ser palíndroma');

      print('Resultado: ${vm.result!.message}');
      print('Prueba 2 pasada ');
    });
  });

  group('Grupo 2 - Pruebas negativas (Palíndromo)', () {
    test('Prueba 3 - Error con palabra vacía', () {
      print('\nPrueba 3 (negativa): palabra vacía');

      // Arrange
      final input = PalindromeInput(word: '   ');
      print('Entrada: (vacía)');

      // Act
      vm.evaluate(input);

      // Assert
      expect(vm.result, isNull);
      expect(vm.error, isNotNull);
      expect(vm.error, contains('Ingresa'), reason: 'Debe pedir ingresar palabra');

      print('Error obtenido: ${vm.error}');
      print('Prueba 3 pasada ');
    });
  });
}
