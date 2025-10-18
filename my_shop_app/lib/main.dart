import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_shop_app/basket_provider.dart';
import 'package:my_shop_app/shop.dart';
import 'package:my_shop_app/newsstand.dart';
import 'package:my_shop_app/info.dart';
import 'package:my_shop_app/profile.dart';
import 'package:my_shop_app/basket.dart';
import 'package:my_shop_app/login.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BasketProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grocery App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Shop(),
      routes: {
        '/shop': (context) => const Shop(),
        '/newsstand': (context) => const NewsstandScreen(),
        '/info': (context) => const Info(),
        '/profile': (context) => const MyProfilePage(),
        '/basket': (context) => const BasketPage(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
