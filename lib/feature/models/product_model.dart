class Product {
  final String id;
  final String name;
  final String image;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "image": image,
    "price": price,
  };

  factory Product.fromMap(Map<String, dynamic> map) => Product(
    id: map["id"],
    name: map["name"],
    image: map["image"],
    price: map["price"],
  );
}
