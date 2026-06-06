class Product {
  const Product({required this.name, required this.price});

  final String name;
  final double price;

  String get formattedPrice {
    final value = price % 1 == 0
        ? price.toInt().toString()
        : price.toStringAsFixed(2);
    return '₡$value';
  }
}
