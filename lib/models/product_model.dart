class ProductModel {
  final int id;
  final String title;
  final double price;
  final double rating;
  final int reviewsCount;
  final String description;
  final String image;
  final List<String>? sizes;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.description,
    required this.image,
    this.sizes,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final reviews = json['reviews'] as List<dynamic>?;

    String image = '';
    if (json['thumbnail'] != null && json['thumbnail'].toString().isNotEmpty) {
      image = json['thumbnail'];
    } else if (json['images'] != null && json['images'].isNotEmpty) {
      image = json['images'][0];
    }

    return ProductModel(
      id: json['id'],
      title: json['title'] ?? '',
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: reviews?.length ?? 0,
      description: json['description'] ?? '',
      image: image,
      sizes: json['sizes'] != null
          ? List<String>.from(json['sizes'])
          : null,
    );
  }
}
