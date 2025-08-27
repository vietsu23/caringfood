import 'package:flutter/material.dart';
import '../../../models/bill.dart';
import '../services/bill_service.dart';
import '../../../models/user.dart';

class BillProvider with ChangeNotifier {
  final BillService _billService = BillService();

  List<Bill> _bills = [];
  bool _isLoading = false;
  String? _error;

  List<Bill> get bills => _bills;
  bool get isLoading => _isLoading;
  String? get error => _error;
  User? _customer;
  User? get customer => _customer;

  void setCustomer(User user) {
    _customer = user;
    notifyListeners();
  }

  Future<void> fetchBills() async {
    _isLoading = true;
    notifyListeners();

    try {
      _bills = await _billService.getAllBills();
      _error = null;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addBill(Bill bill) async {
    try {
      final newBill = await _billService.createBill(bill);
      _bills.add(newBill);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> removeBill(String id) async {
    try {
      await _billService.deleteBill(id);
      _bills.removeWhere((bill) => bill.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}
