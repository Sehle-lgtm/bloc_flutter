import 'package:flutter/material.dart';

import 'register/register_page.dart';
import 'login/login_page.dart';
import 'cart/cart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'BLoC TP',

      initialRoute: '/long',

      routes: {

        '/register': (context) => const RegisterPage(),

        '/login': (context) => LoginPage(),

        '/cart': (context) => const CartPage(),

        '/home': (context) => const Scaffold(
              body: Center(
                child: Text('🏠 Home Page'),
              ),
            ),

        '/confirmation': (context) => const Scaffold(
              body: Center(
                child: Text('✅ Commande confirmée!'),
              ),
            ),
      },
    );
  }
}