class Product {
  final String id;
  final String name;
  final String brand; // marka
  final String model;
  final String part; // parça türü
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.model,
    required this.part,
    required this.price,
    required this.imageUrl,
  });

  factory Product.fromMap(String id, Map<String, dynamic> data) {
    return Product(
      id: id,
      name: data['name'] ?? '',
      brand: data['brand'] ?? '',
      model: data['model'] ?? '',
      part: data['part'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'name': name,
        'brand': brand,
        'model': model,
        'part': part,
        'price': price,
        'imageUrl': imageUrl,
      };
}