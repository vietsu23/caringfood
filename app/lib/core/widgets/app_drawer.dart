import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.lightGreen),
            child: Text(
              "Menu",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text("Sản phẩm"),
            onTap: () {
              Navigator.pushReplacementNamed(context, "/products");
            },
          ),
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text("Danh mục"),
            onTap: () {
              Navigator.pushReplacementNamed(context, "/category");
            },
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text("Hóa đơn"),
            onTap: () {
              Navigator.pushReplacementNamed(context, "/bills");
            },
          ),
        ],
      ),
    );
  }
}
