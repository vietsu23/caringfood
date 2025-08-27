import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/product/providers/product_provider.dart';
import 'features/bill/providers/bill_provider.dart';
import 'features/product/views/product_screen.dart';
import 'features/user/providers/user_provider.dart';
import 'core/widgets/app_drawer.dart';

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
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => BillProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: "/products",
        routes: {
          "/products": (ctx) => const ProductScreen(),
          // sau này thêm /category, /bills, /staff...
        },
      ),
    );
  }
}
