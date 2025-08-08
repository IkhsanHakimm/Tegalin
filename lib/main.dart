import 'package:capstone/pages/auth/forgot_password.dart';
import 'package:capstone/pages/auth/change_password.dart';
import 'package:flutter/material.dart';
import 'pages/auth/login.dart';
import 'pages/auth/register.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const TegalinApp());
}

class TegalinApp extends StatelessWidget {
  const TegalinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Capstone App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Work Sans',
      ),
      debugShowCheckedModeBanner: false,
      home: const Login(), // Login pertama kali
      routes: {
        '/home': (context) => const HomePage(),
        '/login': (context) => const Login(),
        '/register': (context) => Register(),
        '/forgot_password': (context) => ForgotPasswordPage(),
        '/change_password': (context) => const ChangePassword(),
      },
    );
  }
}
