class User {
  final String? id;
  final String username;
  final String phone;
  final int point;
  final String? address;

  User({
    this.id,
    required this.username,
    required this.phone,
    this.point = 0,
    this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["_id"],
      username: json["username"],
      phone: json["phone"],
      point: json["point"] ?? 0,
      address: json["address"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "username": username,
      "phone": phone,
      "point": point,
      "address": address,
    };
  }
}
