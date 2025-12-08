import 'package:flutter/material.dart';
import 'splash_screen.dart';
import 'home_page.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SplashAnimated(),
    routes: {
      '/home': (_) => HomePage(),
    },
  ));
}
