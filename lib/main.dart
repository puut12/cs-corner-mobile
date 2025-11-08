import 'package:flutter/material.dart';
import 'package:cscorner_mobile/screens/menu.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color pastelBlue = Color(0xFFB2D8FF);
    const Color pastelRed = Color(0xFFFFB6B6);
    return MaterialApp(
      title: 'CS Corner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: pastelBlue,
          primary: pastelBlue,
          secondary: pastelRed,  
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: pastelBlue,
          foregroundColor: Colors.black87, 
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: pastelRed, 
            foregroundColor: Colors.black87, 
          ),
        ),

        drawerTheme: const DrawerThemeData(
          backgroundColor: Colors.white,
        ),

        useMaterial3: true,
      ),
      home: MyHomePage(),
    );
  }
}