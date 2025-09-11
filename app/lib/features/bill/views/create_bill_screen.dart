import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/bill.dart';
import '../../../models/product.dart';
import '../../../models/user.dart';
import '../../user/widgets/search_user.dart';
import '../providers/bill_provider.dart';
import '../../product/providers/product_provider.dart';
import './bill_product_item_card.dart';
import 'package:intl/intl.dart';
import '../../../core/widgets/app_bar.dart';
import './confirm_bill_screen.dart';
import '../../staff/providers/staff_provider.dart';

final currencyFormatter = NumberFormat('#,###', 'vi_VN');

class CreateBillScreen extends StatefulWidget {
  final List<Product> initialProducts;

  const CreateBillScreen({super.key, required this.initialProducts});

  @override
  State<CreateBillScreen> createState() => _CreateBillScreenState();
}

class _CreateBillScreenState extends State<CreateBillScreen> {
  User? selectedUser;
  late Map<String, int> quantities;
  late List<Product> selectedProducts;
  String searchQuery = "";
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  double perdiscount = 0; // % giảm giá

  @override
  void initState() {
    super.initState();
    selectedProducts = [...widget.initialProducts];
    quantities = {for (var p in widget.initialProducts) p.id!: 1};
  }

  @override
  Widget build(BuildContext context) {
    final billProvider = Provider.of<BillProvider>(context, listen: false);
    final productProvider = Provider.of<ProductProvider>(context);
    final staff = context.read<StaffProvider>().currentStaff;
    final filteredProducts =
        productProvider.products.where((p) {
          return p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
              p.code.toLowerCase().contains(searchQuery.toLowerCase());
        }).toList();

    // Tính tổng tiền gốc
    double totalAmount = selectedProducts.fold(0, (sum, product) {
      return sum + product.price * (quantities[product.id] ?? 1);
    });

    // Áp dụng giảm giá %
    double discountedTotal = totalAmount * (1 - perdiscount / 100);

    return Scaffold(
      appBar: CustomAppBar(
        title: ("Tạo hóa đơn"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () async {
              // Mở dialog chọn khách hàng
              final user = await showDialog<User>(
                context: context,
                builder: (ctx) {
                  return AlertDialog(
                    title: const Text("Chọn khách hàng"),
                    content: SizedBox(
                      width: double.maxFinite,
                      child: SearchCustomerField(
                        onUserSelected: (u) {
                          context.read<BillProvider>().setCustomer(u);
                          Navigator.pop(ctx, u); // trả user về dialog
                        },
                      ),
                    ),
                  );
                },
              );
              if (user != null) {
                setState(() {
                  selectedUser = user;
                });
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          if (selectedUser != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  const Icon(Icons.person, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text(
                    selectedUser!.username,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

          // 🔎 Ô tìm kiếm sản phẩm
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: "Tìm sản phẩm...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // ... (giữ nguyên phần list sản phẩm và tổng tiền như code bạn)
          Expanded(
            child: ListView(
              children: [
                if (searchQuery.isNotEmpty)
                  ...filteredProducts.map((product) {
                    return Container(
                      color: Colors.white,
                      child: Column(
                        children: [
                          ListTile(
                            leading: Image.network(
                              product.imageUrl,
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.image,
                                  size: 40,
                                  color: Colors.grey,
                                );
                              },
                            ),
                            title: Text(product.name),
                            subtitle: Text(
                              "${currencyFormatter.format(product.price)} VNĐ",
                            ),
                            onTap: () {
                              setState(() {
                                if (!selectedProducts.contains(product)) {
                                  selectedProducts.add(product);
                                  quantities[product.id!] = 1;
                                }
                                _searchController.clear();
                                searchQuery = "";
                              });
                            },
                          ),
                          const Divider(height: 1, color: Colors.grey),
                        ],
                      ),
                    );
                  }),

                // Danh sách sản phẩm trong hóa đơn
                ...selectedProducts.map((product) {
                  final quantity = quantities[product.id] ?? 1;
                  return BillProductItemCard(
                    product: product,
                    quantity: quantity,
                    onIncrease: () {
                      final maxQuantity = product.quantity;
                      if (quantity < maxQuantity) {
                        setState(() {
                          quantities[product.id!] = quantity + 1;
                        });
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "${product.name} chỉ còn $maxQuantity sản phẩm trong kho!",
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    onDecrease: () {
                      if (quantity > 1) {
                        setState(() {
                          quantities[product.id!] = quantity - 1;
                        });
                      }
                    },
                    onRemove: () {
                      setState(() {
                        selectedProducts.remove(product);
                        quantities.remove(product.id!);
                      });
                    },
                  );
                }).toList(),
              ],
            ),
          ),

          // Tổng tiền + giảm giá + nút tạo hóa đơn
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text("Giảm giá:"),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 50,
                      child: TextField(
                        controller: _discountController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 4,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            perdiscount = double.tryParse(value) ?? 0;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text("%"),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  "Tổng tiền: ${currencyFormatter.format(discountedTotal)} VNĐ",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreen,
                    ),
                    onPressed: () async {
                      final newBill = Bill(
                        products:
                            selectedProducts.map((p) {
                              return BillProduct(
                                productId: p.id!,
                                quantity: quantities[p.id] ?? 1,
                              );
                            }).toList(),
                        totalAmount: discountedTotal,
                        perdiscount: perdiscount,
                        sellDate: DateTime.now(),
                        staff: staff?.id ?? "",
                        userId: selectedUser?.id,
                      );

                      // Mở màn hình xác nhận
                      final confirmed = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder:
                              (ctx) => ConfirmBillScreen(
                                bill: newBill,
                                selectedProducts: selectedProducts,
                                quantities: quantities,
                                customerName:
                                    selectedUser?.username ?? "Chưa chọn",
                                staffName: staff?.name ?? "Chưa xác nhận",
                              ),
                        ),
                      );

                      if (confirmed == true) {
                        // Gửi hóa đơn lên server
                        await billProvider.addBill(newBill);

                        // Pop về trang sản phẩm
                        Navigator.pop(context);

                        // Reload lại danh sách sản phẩm
                        final productProvider = context.read<ProductProvider>();
                        await productProvider.fetchProducts();
                      }
                    },

                    child: const Text(
                      "Tạo hóa đơn",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
