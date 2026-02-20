import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sushi_menu/models/shop.dart';
import 'package:sushi_menu/pages/cart_page.dart';
import 'package:sushi_menu/pages/intro_page.dart';
import 'package:sushi_menu/pages/menu_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Shop(),
      child: Main(),
      ),
  );
}

class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const IntroPage(),
      routes: {
        '/intropage': (context) => const IntroPage(),
        '/menupage': (context) => const MenuPage(),
        '/cartpage': (context) => const CartPage(),
      },
    );
  }
}
