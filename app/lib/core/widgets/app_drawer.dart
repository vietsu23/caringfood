import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../features/staff/providers/staff_provider.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final staffProvider = context.watch<StaffProvider>();
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.lightGreen),
            child: Text(
              staffProvider.currentStaff?.name ?? "Chưa đăng nhập",
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text("Bán Hàng"),
            onTap: () {
              Navigator.pushReplacementNamed(context, "/products");
            },
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text("Quản Lý"),
            onTap: () {
              Navigator.pushReplacementNamed(context, "/bills");
            },
          ),
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text("Kiểm kho"),
            onTap: () {
              Navigator.pushReplacementNamed(context, "/warehouse");
            },
          ),
        ],
      ),
    );
  }
}
