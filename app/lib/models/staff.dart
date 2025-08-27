class Staff {
  final String? id;
  final String name;
  final String phone;
  final String password;
  final String role;
  final DateTime createdAt;

  Staff({
    this.id,
    required this.name,
    required this.phone,
    required this.password,
    this.role = "staff",
    required this.createdAt,
  });

  factory Staff.fromJson(Map<String, dynamic> json) {
    return Staff(
      id: json["_id"],
      name: json["name"],
      phone: json["phone"],
      password: json["password"],
      role: json["role"] ?? "staff",
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "phone": phone,
      "password": password,
      "role": role,
      "createdAt": createdAt.toIso8601String(),
    };
  }
}
