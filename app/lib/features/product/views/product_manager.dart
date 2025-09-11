import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import './product_item_card.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/app_bar.dart';
import 'add_product_screen.dart';

class ProductManagerScreen extends StatefulWidget {
  const ProductManagerScreen({super.key});

  @override
  State<ProductManagerScreen> createState() => _ProductManagerScreenState();
}

class _ProductManagerScreenState extends State<ProductManagerScreen> {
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

          Row(
            children: [
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddProductScreen(),
                    ),
                  );

                  // Nếu thêm sản phẩm thành công -> reload danh sách
                  if (result == true) {
                    Provider.of<ProductProvider>(
                      context,
                      listen: false,
                    ).fetchProducts();
                  }
                },
                icon: const Icon(Icons.add),
                label: const Text("Thêm sản phẩm"),
              ),

              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/importProduct');
                },
                icon: Icon(Icons.download),
                label: const Text("Nhập kho"),
              ),
            ],
          ),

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
