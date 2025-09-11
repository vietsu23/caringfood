import 'dart:io';
import 'package:dio/dio.dart';
import '../../../services/api/dio_client.dart';
import '../../../models/product.dart';

class ProductService {
  final Dio _dio = DioClient().dio;

  /// Lấy toàn bộ sản phẩm
  Future<List<Product>> getAllProducts() async {
    try {
      final response = await _dio.get("/api/products/");
      print("📦 API Response: ${response.data}");
      return (response.data as List)
          .map((item) => Product.fromJson(item))
          .toList();
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  /// Lấy sản phẩm theo id
  Future<Product> getProductById(String id) async {
    try {
      final response = await _dio.get("/api/products/$id");
      return Product.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  /// Thêm sản phẩm mới (có upload ảnh)
  Future<Product> addProduct({
    required String code,
    required String name,
    required double price,
    required int quantity,
    String? description,
    required File imageFile,
    required double importedPrice,
    required String barcode,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        "code": code,
        "name": name,
        "price": price,
        "quantity": quantity,
        "description": description,
        "image": await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split("/").last,
        ),
        "importedPrice": importedPrice,
        "barcode": barcode,
      });

      final response = await _dio.post("/api/products/", data: formData);
      return Product.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  /// Cập nhật sản phẩm
  Future<Product> updateProduct(
    String id, {
    String? code,
    String? name,
    double? price,
    int? quantity,
    String? description,
    File? imageFile,
    double? sale,
  }) async {
    try {
      final Map<String, dynamic> data = {};
      if (code != null) data["code"] = code;
      if (name != null) data["name"] = name;
      if (price != null) data["price"] = price;
      if (quantity != null) data["quantity"] = quantity;
      if (description != null) data["description"] = description;
      if (sale != null) data["sale"] = sale;

      FormData formData = FormData.fromMap(data);

      if (imageFile != null) {
        formData.files.add(
          MapEntry(
            "file",
            await MultipartFile.fromFile(
              imageFile.path,
              filename: imageFile.path.split("/").last,
            ),
          ),
        );
      }

      final response = await _dio.put("/api/products/$id", data: formData);
      return Product.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  /// Xóa sản phẩm
  Future<void> deleteProduct(String id) async {
    try {
      await _dio.delete("/api/products/$id");
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }

  /// Nhập kho (importProducts)
  Future<Product> importProduct(String id, int quantityToAdd) async {
    try {
      final response = await _dio.patch(
        "/api/products/$id/nhapkho",
        data: {"quantity": quantityToAdd},
      );
      return Product.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }
}
