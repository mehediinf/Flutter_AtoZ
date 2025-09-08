import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_a_to_z/HomePage/home_page.dart';

import 'SplashScreen/splash_screen.dart';
import 'SplashScreen/splash_screen_1.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),

    );



  }
}
