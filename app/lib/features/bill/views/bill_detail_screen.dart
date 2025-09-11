import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../models/bill.dart';
import '../providers/bill_provider.dart';
import '../../user/providers/user_provider.dart';

class BillDetailScreen extends StatefulWidget {
  final String billId;

  const BillDetailScreen({Key? key, required this.billId}) : super(key: key);

  @override
  State<BillDetailScreen> createState() => _BillDetailScreenState();
}

class _BillDetailScreenState extends State<BillDetailScreen> {
  final currencyFormatter = NumberFormat('#,###', 'vi_VN');
  final dateFormatter = DateFormat('dd/MM/yyyy HH:mm');

  Future<void> _fetchBillDetail() async {
    await context.read<BillProvider>().fetchBillById(widget.billId);
  }

  @override
  void initState() {
    super.initState();
    _fetchBillDetail();
  }

  @override
  Widget build(BuildContext context) {
    final billProvider = context.watch<BillProvider>();
    final bill = billProvider.selectedBill;

    if (bill == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // lấy tên khách hàng từ userProvider
    final userProvider = context.read<UserProvider>();
    final customerName = userProvider.getUserNameById(bill.userId);

    return Scaffold(
      appBar: AppBar(title: const Text("Chi tiết hóa đơn")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Mã hóa đơn: ${bill.id ?? ''}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Khách hàng: $customerName"),
            Text("Nhân viên: ${bill.staff}"),
            Text("Ngày bán: ${dateFormatter.format(bill.sellDate)}"),
            const Divider(height: 24),

            const Text(
              "Danh sách sản phẩm:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Column(
              children:
                  bill.products.map((bp) {
                    return ListTile(
                      leading: const Icon(Icons.shopping_bag),
                      title: Text("Mã SP: ${bp.productId}"),
                      subtitle: Text("Số lượng: ${bp.quantity}"),
                    );
                  }).toList(),
            ),

            const Divider(height: 24),
            Text("Chiết khấu: ${bill.perdiscount}%"),
            Text(
              "Tổng tiền: ${currencyFormatter.format(bill.totalAmount)} VNĐ",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
