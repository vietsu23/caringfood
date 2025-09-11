import 'dart:io';
import 'package:flutter/foundation.dart';
import '../../../models/product.dart';
import '../services/product_service.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();

  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _filteredProducts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Lấy toàn bộ sản phẩm
  Future<void> fetchProducts() async {
    _setLoading(true);
    try {
      _products = await _productService.getAllProducts();
      _filteredProducts = List.from(_products);
      _error = null;
      print(_products);
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredProducts = List.from(_products);
    } else {
      query = query.toLowerCase();
      _filteredProducts =
          _products.where((p) {
            final name = p.name?.toLowerCase() ?? "";
            final code = p.code?.toLowerCase() ?? "";
            return name.contains(query) || code.contains(query);
          }).toList();
    }
    notifyListeners();
  }

  /// Lấy sản phẩm theo id
  Future<Product?> getProductById(String id) async {
    try {
      return await _productService.getProductById(id);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// Thêm sản phẩm
  Future<void> addProduct({
    required String code,
    required String name,
    required double price,
    required int quantity,
    String? description,
    required File imageFile,
    required double importedPrice,
    required String barcode,
  }) async {
    _setLoading(true);
    try {
      final newProduct = await _productService.addProduct(
        code: code,
        name: name,
        price: price,
        quantity: quantity,
        description: description,
        imageFile: imageFile,
        importedPrice: importedPrice,
        barcode: barcode,
      );
      _products.add(newProduct);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  /// Cập nhật sản phẩm
  Future<void> updateProduct(
    String id, {
    String? code,
    String? name,
    double? price,
    int? quantity,
    String? description,
    File? imageFile,
    double? sale,
  }) async {
    _setLoading(true);
    try {
      final updatedProduct = await _productService.updateProduct(
        id,
        code: code,
        name: name,
        price: price,
        quantity: quantity,
        description: description,
        imageFile: imageFile,
        sale: sale,
      );

      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = updatedProduct;
      }
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  /// Xóa sản phẩm
  Future<void> deleteProduct(String id) async {
    _setLoading(true);
    try {
      await _productService.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  /// Nhập kho
  Future<void> importProduct(String id, int quantityToAdd) async {
    _setLoading(true);
    try {
      final updatedProduct = await _productService.importProduct(
        id,
        quantityToAdd,
      );

      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = updatedProduct;
      }
      _error = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
  }

  /// Helper set loading
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
