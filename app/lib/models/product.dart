class Product {
  final String? id;
  final String code;
  final String name;
  final double price;
  final int quantity;
  final String? description;
  final String imageUrl;
  final String? category; // chỉ lưu ObjectId, nếu cần chi tiết thì join thêm
  final double sale;
  final DateTime importedDate;

  Product({
    this.id,
    required this.code,
    required this.name,
    required this.price,
    required this.quantity,
    this.description,
    this.imageUrl = "https://via.placeholder.com/150",
    this.category,
    this.sale = 0,
    required this.importedDate,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json["_id"],
      code: json["code"],
      name: json["name"],
      price: (json["price"] as num).toDouble(),
      quantity: json["quantity"],
      description: json["description"],
      imageUrl: json["imageUrl"] ?? "https://via.placeholder.com/150",
      category: json["category"],
      sale: (json["sale"] ?? 0).toDouble(),
      importedDate: DateTime.parse(json["importedDate"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "code": code,
      "name": name,
      "price": price,
      "quantity": quantity,
      "description": description,
      "imageUrl": imageUrl,
      "category": category,
      "sale": sale,
      "importedDate": importedDate.toIso8601String(),
    };
  }
}
