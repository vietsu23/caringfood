import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:barcode_widget/barcode_widget.dart';

import '../providers/product_provider.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _importedPriceController = TextEditingController();

  File? _selectedImage;
  String? _generatedBarcode;

  /// Sinh chuỗi barcode ngẫu nhiên 12 số
  String _generateBarcodeNumber({int length = 12}) {
    final random = Random();
    return List.generate(length, (_) => random.nextInt(10)).join();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Không chọn ảnh nào")));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng chọn ảnh sản phẩm")),
      );
      return;
    }

    // Nếu chưa có barcode thì sinh mới
    _generatedBarcode ??= _generateBarcodeNumber();

    final provider = Provider.of<ProductProvider>(context, listen: false);

    await provider.addProduct(
      code: _codeController.text.trim(),
      name: _nameController.text.trim(),
      price: double.parse(_priceController.text.trim()),
      quantity: int.parse(_quantityController.text.trim()),
      description: _descriptionController.text.trim(),
      imageFile: _selectedImage!,
      importedPrice: double.parse(_importedPriceController.text.trim()),
      barcode: _generatedBarcode!, // gửi chuỗi barcode
    );

    if (provider.error == null) {
      if (!mounted) return;
      Navigator.pop(
        context,
        true,
      ); // quay về màn hình trước, có thể truyền "true" để biết là thêm thành công
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(provider.error!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Thêm sản phẩm")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _codeController,
                    decoration: const InputDecoration(labelText: "Mã sản phẩm"),
                    validator: (v) => v!.isEmpty ? "Không được bỏ trống" : null,
                  ),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: "Tên sản phẩm",
                    ),
                    validator: (v) => v!.isEmpty ? "Không được bỏ trống" : null,
                  ),
                  TextFormField(
                    controller: _importedPriceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "Giá nhập"),
                    validator: (v) => v!.isEmpty ? "Không được bỏ trống" : null,
                  ),
                  TextFormField(
                    controller: _priceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "Giá bán"),
                    validator: (v) => v!.isEmpty ? "Không được bỏ trống" : null,
                  ),
                  TextFormField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: "Số lượng"),
                    validator: (v) => v!.isEmpty ? "Không được bỏ trống" : null,
                  ),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(labelText: "Mô tả"),
                  ),
                  const SizedBox(height: 16),
                  _selectedImage != null
                      ? Image.file(_selectedImage!, height: 120)
                      : const Text("Chưa chọn ảnh"),
                  TextButton.icon(
                    onPressed: _pickImage,
                    icon: const Icon(Icons.image),
                    label: const Text("Chọn ảnh"),
                  ),
                  const SizedBox(height: 20),

                  // Hiển thị barcode nếu đã sinh
                  if (_generatedBarcode != null)
                    Column(
                      children: [
                        const Text("Mã vạch sản phẩm:"),
                        const SizedBox(height: 10),
                        BarcodeWidget(
                          barcode: Barcode.code128(),
                          data: _generatedBarcode!,
                          width: 200,
                          height: 80,
                          drawText: true,
                        ),
                      ],
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _generatedBarcode = _generateBarcodeNumber();
                        });
                      },
                      icon: const Icon(Icons.qr_code),
                      label: const Text("Sinh mã vạch"),
                    ),

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: provider.isLoading ? null : _submit,
                    child:
                        provider.isLoading
                            ? const CircularProgressIndicator()
                            : const Text("Thêm sản phẩm"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
