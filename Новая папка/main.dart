import 'package:flutter/material.dart';
import './screens/registration_screen.dart';

void main(List<String> args) => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
      ),
      home: const RegistrationScreen(), 
      debugShowCheckedModeBanner: false,
    );
  }
}