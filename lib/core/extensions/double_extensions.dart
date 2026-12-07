extension DoubleExtensions on double {
  String get toPrice {
    return '\$${toStringAsFixed(2)}';
  }

  String get toPercentage {
    return '%${toStringAsFixed(2)}';
  }
}