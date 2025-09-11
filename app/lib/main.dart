import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/product/providers/product_provider.dart';
import 'features/bill/providers/bill_provider.dart';
import 'features/product/views/product_screen.dart';
import 'features/user/providers/user_provider.dart';
import 'features/staff/providers/staff_provider.dart';
import 'features/staff/views/login_staff_screen.dart';
import 'features/bill/views/list_bill_screen.dart';
import 'features/product/views/product_manager.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()..fetchUsers()),
        ChangeNotifierProvider(create: (_) => BillProvider()),
        ChangeNotifierProvider(create: (_) => StaffProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: "/login",
        routes: {
          "/login": (ctx) => const LoginScreen(),
          "/products": (ctx) => const ProductScreen(),
          "/bills": (ctx) => ListBillScreen(),
          "/warehouse": (ctx) => const ProductManagerScreen(),
        },
      ),
    );
  }
}
