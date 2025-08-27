class Bill {
  final String? id;
  final String? userId;
  final List<BillProduct> products;
  final double totalAmount;
  final double perdiscount;
  final DateTime sellDate;
  final String staff;

  Bill({
    this.id,
    this.userId,
    required this.products,
    required this.totalAmount,
    this.perdiscount = 0,
    required this.sellDate,
    required this.staff,
  });

  factory Bill.fromJson(Map<String, dynamic> json) {
    return Bill(
      id: json["_id"],
      userId: json["userId"],
      products:
          (json["products"] as List)
              .map((p) => BillProduct.fromJson(p))
              .toList(),
      totalAmount: (json["totalAmount"] as num).toDouble(),
      perdiscount: (json["perdiscount"] ?? 0).toDouble(),
      sellDate: DateTime.parse(json["sellDate"]),
      staff: json["staff"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "userId": userId,
      "products": products.map((p) => p.toJson()).toList(),
      "totalAmount": totalAmount,
      "perdiscount": perdiscount,
      "sellDate": sellDate.toIso8601String(),
      "staff": staff,
    };
  }
}

class BillProduct {
  final String productId;
  final int quantity;

  BillProduct({required this.productId, required this.quantity});

  factory BillProduct.fromJson(Map<String, dynamic> json) {
    return BillProduct(
      productId: json["productId"],
      quantity: json["quantity"],
    );
  }

  Map<String, dynamic> toJson() {
    return {"productId": productId, "quantity": quantity};
  }
}
