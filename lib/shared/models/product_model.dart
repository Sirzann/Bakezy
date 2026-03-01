class ProductModel {
  final int id;
  final String name;
  final String category; // breads | pastries | cakes | cookies
  final double price;
  final double rating;
  final int reviews;
  final String image; // emoji string
  final String? badge; // Bestseller | New | Popular | null
  final String description;
  final List<String> tags;
  final String time;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.image,
    this.badge,
    required this.description,
    required this.tags,
    required this.time,
  });
}
