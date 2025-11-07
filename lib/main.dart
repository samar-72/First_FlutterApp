import 'package:firstproject/widgets/splash_screen.dart';
import 'package:firstproject/home_page.dart';
import 'package:firstproject/textexample.dart';
import 'package:flutter/material.dart';

import 'features/Auth/presentation/screens/login_screen.dart';
import 'features/Auth/presentation/screens/signup_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purpleAccent)
      ),//
      debugShowCheckedModeBanner: false,
      home: SignupScreen (),
    ); //
  }
}

