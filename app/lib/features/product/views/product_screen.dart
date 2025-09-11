import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import './product_item_card.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/app_bar.dart';
import 'widget/barcode_scanner_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Gọi API khi màn hình được load
    Future.microtask(
      () =>
          Provider.of<ProductProvider>(context, listen: false).fetchProducts(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final products = productProvider.products;

    return Scaffold(
      appBar: const CustomAppBar(title: "Sản Phẩm"),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          // 🔍 Thanh tìm kiếm
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "Tìm kiếm theo tên hoặc mã sản phẩm...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (value) {
                      productProvider.searchProducts(value);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.qr_code_scanner, size: 30),
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BarcodeScannerScreen(),
                      ),
                    );

                    if (result != null && result is String) {
                      _searchController.text = result;
                      productProvider.searchProducts(result);
                    }
                  },
                ),
              ],
            ),
          ),

          // 📋 Danh sách sản phẩm
          Expanded(
            child:
                productProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : products.isEmpty
                    ? const Center(child: Text("Không có sản phẩm nào"))
                    : ListView.builder(
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        return ProductItemCard(product: products[index]);
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
