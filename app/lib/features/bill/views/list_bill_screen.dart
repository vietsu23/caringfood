import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../bill/providers/bill_provider.dart';
import './bill_item_card.dart';
import '../../staff/providers/staff_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/app_bar.dart';
import 'bill_detail_screen.dart';

class ListBillScreen extends StatefulWidget {
  const ListBillScreen({super.key});

  @override
  State<ListBillScreen> createState() => _ListBillScreenState();
}

class _ListBillScreenState extends State<ListBillScreen> {
  Future<void> _refreshBills() async {
    final staffId =
        context.read<StaffProvider>().currentStaff?.id ?? ""; // staff hiện tại
    await context.read<BillProvider>().fetchBillsByStaffId(staffId);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshBills();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Danh sách hóa đơn"),
      drawer: const AppDrawer(),
      body: Consumer<BillProvider>(
        builder: (context, billProvider, child) {
          if (billProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (billProvider.error != null) {
            return Center(child: Text("Lỗi: ${billProvider.error}"));
          }

          final bills = billProvider.bills;

          if (bills.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshBills,
              child: ListView(
                children: const [
                  SizedBox(height: 100),
                  Center(child: Text("Chưa có hóa đơn nào")),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshBills,
            child: ListView.builder(
              itemCount: bills.length,
              itemBuilder: (context, index) {
                final bill = bills[index];
                return BillItemCard(
                  bill: bill,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => BillDetailScreen(billId: bill.id!),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
