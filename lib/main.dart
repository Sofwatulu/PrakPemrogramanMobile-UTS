// lib/main.dart

import 'package:flutter/material.dart';
import 'package:perfect_shoes_uts/models/cart_model.dart';
import 'package:perfect_shoes_uts/models/shoe_model.dart';
import 'package:perfect_shoes_uts/views/cart_page.dart';
import 'package:perfect_shoes_uts/views/detail_page.dart';
import 'package:perfect_shoes_uts/views/home_page.dart';

// Instance global keranjang
final Cart cart = Cart();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perfect Shoes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
        fontFamily: 'Helvetica',
      ),
      initialRoute: HomePage.routeName,
      routes: {
        HomePage.routeName: (context) => const HomePage(),
        CartPage.routeName: (context) => const CartPage(),
        DetailPage.routeName: (context) {
          final shoe = ModalRoute.of(context)!.settings.arguments as Shoe;
          return DetailPage(shoe: shoe);
        },
      },
    );
  }
}