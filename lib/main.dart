import 'package:flutter/material.dart';
import 'package:flutter_machine_test/product_list/providers/cart_provider.dart';
import 'package:flutter_machine_test/product_list/providers/product_provider.dart';
import 'package:flutter_machine_test/product_list/screens/product_list_screen.dart';
import 'package:provider/provider.dart';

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
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Machine Test',
        theme: ThemeData(primarySwatch: Colors.blue),
        home:  ProductListScreen(),
      ),
    );
  }
}
