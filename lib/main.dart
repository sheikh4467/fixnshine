import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const FixNShineApp());
}

class FixNShineApp extends StatelessWidget {
  const FixNShineApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fix n Shine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      home: const SplashScreen(),
    );
  }
}