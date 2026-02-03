class Formatters {
  static String money(double value) {
    return '\$${value.toStringAsFixed(2)}';
  }

  static String twoDecimals(double value) {
    return value.toStringAsFixed(2);
  }
}
