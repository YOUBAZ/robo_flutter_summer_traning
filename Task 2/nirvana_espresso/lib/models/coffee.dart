/// A single product shown on the home screen.
class Coffee {
  const Coffee({
    required this.name,
    required this.subtitle,
    required this.category,
    required this.price,
    required this.rating,
    required this.image,
  });

  final String name;

  /// The small grey line under the name, e.g. "Deep Foam".
  final String subtitle;

  /// Used by the category chips, e.g. "Latte".
  final String category;

  final double price;
  final double rating;

  /// Asset path of the product photo.
  final String image;
}
