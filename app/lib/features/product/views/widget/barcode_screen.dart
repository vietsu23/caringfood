import 'package:flutter/material.dart';
import '../../../../models/product.dart';

class BarcodeScreen extends StatelessWidget {
  final Product product;

  const BarcodeScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mã vạch sản phẩm")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                product.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text("Mã: ${product.code}"),
              const SizedBox(height: 20),
              if (product.barcode != null) ...[
                Text("Barcode: ${product.barcode}"),
                const SizedBox(height: 16),
                Image.network(
                  "https://barcodeapi.org/api/128/${product.barcode!}",
                  height: 100,
                ),
              ] else
                const Text("Sản phẩm chưa có barcode"),
            ],
          ),
        ),
      ),
    );
  }
}
