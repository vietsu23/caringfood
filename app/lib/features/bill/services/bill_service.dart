import 'package:dio/dio.dart';
import '../../../models/bill.dart';
import '../../../services/api/dio_client.dart';

class BillService {
  final Dio _dio = DioClient().dio;

  /// Lấy toàn bộ bill
  Future<List<Bill>> getAllBills() async {
    try {
      final response = await _dio.get("/api/bills/");
      final data = response.data as List;
      return data.map((json) => Bill.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Lỗi khi lấy danh sách hóa đơn: $e");
    }
  }

  /// Lấy bill theo id
  Future<Bill> getBillById(String id) async {
    try {
      final response = await _dio.get("/api/bills/$id");
      return Bill.fromJson(response.data);
    } catch (e) {
      throw Exception("Lỗi khi lấy hóa đơn theo id: $e");
    }
  }

  /// Tạo bill mới
  Future<Bill> createBill(Bill bill) async {
    try {
      final response = await _dio.post("/api/bills/", data: bill.toJson());
      return Bill.fromJson(response.data);
    } catch (e) {
      throw Exception("Lỗi khi tạo hóa đơn: $e");
    }
  }

  /// Xóa bill
  Future<void> deleteBill(String id) async {
    try {
      await _dio.delete("/api/bills/$id");
    } catch (e) {
      throw Exception("Lỗi khi xóa hóa đơn: $e");
    }
  }
}
