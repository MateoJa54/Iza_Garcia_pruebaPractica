import 'package:flutter/foundation.dart';

import '../model/grape_input.dart';
import '../model/grape_result.dart';

class GrapesViewModel extends ChangeNotifier {
  GrapeResult? _result;
  String? _error;

  GrapeResult? get result => _result;
  String? get error => _error;

  void clear() {
    _result = null;
    _error = null;
    notifyListeners();
  }

  //Calcula el pago del embarque de uva.
  void calculate(GrapeInput input) {
    _result = null;
    _error = null;

    // Validación 
    final validationError = input.validate();
    if (validationError != null) {
      _error = validationError;
      notifyListeners();
      return;
    }

    final type = input.normalizedType;
    final size = input.size;

    double adjustment = 0.0;

    switch (type) {
      case 'A':
        if (size == 1) {
          adjustment = 0.20;
        } else {
          adjustment = 0.30;
        }
        break;

      case 'B':
        if (size == 1) {
          adjustment = -0.30;
        } else {
          adjustment = -0.50; 
        }
        break;

      default:
        _error = 'Tipo inválido. Usa A o B.';
        notifyListeners();
        return;
    }

    final finalPrice = input.priceInitial + adjustment;

    if (finalPrice < 0) {
      _error = 'El precio final por kilo no puede ser negativo.';
      notifyListeners();
      return;
    }

    // Total a pagar
    double total = 0.0;
    for (int i = 0; i < input.kilos; i++) {
      total += finalPrice;
    }
    final message =
        'Tipo $type - Tamaño $size\nPrecio final/kg: \$${finalPrice.toStringAsFixed(2)}\nTotal: \$${total.toStringAsFixed(2)}';

    _result = GrapeResult(
      finalPricePerKilo: finalPrice,
      total: total,
      message: message,
    );

    notifyListeners();
  }
}
