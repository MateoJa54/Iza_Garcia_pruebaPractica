class GrapeInput {
  final double priceInitial; 
  final String type; //a b
  final int size; 
  final int kilos; 

  const GrapeInput({
    required this.priceInitial,
    required this.type,
    required this.size,
    required this.kilos,
  });

  String get normalizedType => type.trim().toUpperCase();

//validaciones
  String? validate() {
    if (priceInitial <= 0) return 'El precio inicial debe ser mayor a 0.';
    final t = normalizedType;
    if (t != 'A' && t != 'B') return 'El tipo debe ser A o B.';
    if (size != 1 && size != 2) return 'El tamaño debe ser 1 o 2.';
    if (kilos <= 0) return 'Los kilos deben ser mayor a 0.';
    return null;
  }
}
