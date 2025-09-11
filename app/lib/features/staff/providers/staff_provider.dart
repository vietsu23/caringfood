import 'package:flutter/material.dart';
import '../../../models/staff.dart';
import '../services/staff_service.dart';

class StaffProvider with ChangeNotifier {
  Staff? _currentStaff;
  bool _isLoading = false;
  String? _error;
  final StaffService _staffService = StaffService();

  Staff? get currentStaff => _currentStaff;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Login nhân viên
  Future<bool> login(String phone, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final staff = await _staffService.login(phone, password);
      if (staff != null) {
        _currentStaff = staff;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = "Sai số điện thoại hoặc mật khẩu";
      }
    } catch (e) {
      _error = "Đăng nhập thất bại: $e";
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  /// Logout
  void logout() {
    _currentStaff = null;
    notifyListeners();
  }
}
