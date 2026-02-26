class ProductModel {
  int? id;
  String title;
  String image;
  double price;
  String category;

  ProductModel({
    this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json["id"],
    title: json["title"],
    image: json["image"],
    price: (json['price'] as num).toDouble(),
    category: json["category"],
  );
}
