import 'package:flutter/material.dart';
import 'package:kolestrol_checker/uiscreen/login_screen.dart';
import 'package:kolestrol_checker/uiscreen/splash_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Kolesterol',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) =>  SplashScreen(),
      },
    );
  }
}
