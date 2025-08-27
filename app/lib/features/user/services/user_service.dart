import 'package:dio/dio.dart';
import '../../../models/user.dart';
import '../../../services/api/dio_client.dart';

class UserService {
  final Dio _dio = DioClient().dio;

  /// Lấy toàn bộ user
  Future<List<User>> getAllUsers() async {
    try {
      final response = await _dio.get("/api/users/");
      final data = response.data as List;
      return data.map((json) => User.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Lỗi khi lấy danh sách người dùng: $e");
    }
  }

  /// Lấy user theo id
  Future<User> getUserById(String id) async {
    try {
      final response = await _dio.get("/api/users/$id");
      return User.fromJson(response.data);
    } catch (e) {
      throw Exception("Lỗi khi lấy thông tin người dùng: $e");
    }
  }

  /// Tạo user mới
  Future<User> createUser(User user) async {
    try {
      final response = await _dio.post("/api/users/", data: user.toJson());
      return User.fromJson(response.data);
    } catch (e) {
      throw Exception("Lỗi khi tạo người dùng: $e");
    }
  }

  /// Cập nhật user
  Future<User> updateUser(String id, Map<String, dynamic> updatedData) async {
    try {
      final response = await _dio.put("/api/users/$id", data: updatedData);
      return User.fromJson(response.data);
    } catch (e) {
      throw Exception("Lỗi khi cập nhật người dùng: $e");
    }
  }

  /// Xóa user
  Future<void> deleteUser(String id) async {
    try {
      await _dio.delete("/api/users/$id");
    } catch (e) {
      throw Exception("Lỗi khi xóa người dùng: $e");
    }
  }
}
