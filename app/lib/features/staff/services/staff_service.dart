import 'package:dio/dio.dart';
import '../../../models/staff.dart';
import '../../../services/api/dio_client.dart';

class StaffService {
  final Dio _dio = DioClient().dio;

  /// Đăng nhập nhân viên (phone + password)
  Future<Staff> login(String phone, String password) async {
    try {
      final response = await _dio.post(
        "/api/staffs/login",
        data: {"phone": phone, "password": password},
      );

      return Staff.fromJson(response.data);
    } catch (e) {
      throw Exception("Đăng nhập thất bại: $e");
    }
  }
}
