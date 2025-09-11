import 'package:app/features/user/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/bill.dart';
import 'package:intl/intl.dart';
import '../../user/providers/user_provider.dart';

final currencyFormatter = NumberFormat('#,###', 'vi_VN');
final dateFormatter = DateFormat('dd/MM/yyyy HH:mm');

class BillItemCard extends StatelessWidget {
  final Bill bill;
  final VoidCallback? onTap;

  const BillItemCard({super.key, required this.bill, this.onTap});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final customerName = userProvider.getUserNameById(bill.userId);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        title: Text("Khách hàng: $customerName"),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Ngày bán: ${bill.sellDate != null ? dateFormatter.format(bill.sellDate!) : 'Chưa có'}",
            ),
            Text(
              "Tổng tiền: ${currencyFormatter.format(bill.totalAmount)} VNĐ",
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
