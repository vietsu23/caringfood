import 'package:flutter/material.dart';
import '../../../models/bill.dart';
import '../../../models/product.dart';
import 'package:intl/intl.dart';

final currencyFormatter = NumberFormat('#,###', 'vi_VN');

class ConfirmBillScreen extends StatelessWidget {
  final Bill bill;
  final List<Product> selectedProducts;
  final Map<String, int> quantities;
  final String customerName;
  final String staffName;

  const ConfirmBillScreen({
    super.key,
    required this.bill,
    required this.selectedProducts,
    required this.quantities,
    required this.customerName,
    required this.staffName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Xác nhận hóa đơn")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Khách hàng: $customerName"),
            Text("Nhân viên: $staffName"),
            const SizedBox(height: 12),
            const Text(
              "Danh sách sản phẩm:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: ListView(
                children:
                    selectedProducts.map((p) {
                      final qty = quantities[p.id] ?? 1;
                      return Text(
                        "- ${p.name} x$qty = ${currencyFormatter.format(p.price * qty)} VNĐ",
                      );
                    }).toList(),
              ),
            ),
            const Divider(),
            Text("Giảm giá: ${bill.perdiscount}%"),
            Text(
              "Tổng tiền: ${currencyFormatter.format(bill.totalAmount)} VNĐ",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text("Hủy"),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text("Xác nhận"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
