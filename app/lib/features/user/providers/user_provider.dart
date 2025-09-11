import 'package:flutter/material.dart';
import '../../../models/user.dart';
import '../services/user_service.dart';

class UserProvider with ChangeNotifier {
  final UserService _userService = UserService();

  List<User> _users = [];
  bool _isLoading = false;
  String? _error;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Lấy tất cả user
  Future<void> fetchUsers() async {
    _isLoading = true;
    notifyListeners();

    try {
      _users = await _userService.getAllUsers();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Thêm user
  Future<void> addUser(User user) async {
    try {
      final newUser = await _userService.createUser(user);
      _users.add(newUser);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Cập nhật user
  Future<void> updateUser(String id, Map<String, dynamic> updatedData) async {
    try {
      final updatedUser = await _userService.updateUser(id, updatedData);
      final index = _users.indexWhere((u) => u.id == id);
      if (index != -1) {
        _users[index] = updatedUser;
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Xóa user
  Future<void> removeUser(String id) async {
    try {
      await _userService.deleteUser(id);
      _users.removeWhere((user) => user.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  /// Tìm kiếm user theo tên hoặc số điện thoại
  List<User> searchUsers(String query) {
    if (query.isEmpty) return [];

    return _users.where((u) {
      final name = u.username?.toLowerCase() ?? '';
      final phone = u.phone ?? '';
      return name.contains(query.toLowerCase()) || phone.contains(query);
    }).toList();
  }

  String getUserNameById(String? userId) {
    if (userId == null) return "Khách lẻ";
    final user = _users.firstWhere(
      (u) => u.id == userId,
      orElse: () => User(id: '', username: 'Khách lẻ', phone: '', address: ''),
    );
    return user.username;
  }
}
