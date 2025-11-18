import 'package:flutter/material.dart';
import 'package:cscorner_mobile/screens/login.dart';
import 'package:provider/provider.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:cscorner_mobile/providers/auth_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color pastelBlue = Color(0xFFB2D8FF);
    const Color blue = Color.fromARGB(255, 10, 6, 244);
    return MultiProvider(
      providers: [
        Provider<CookieRequest>(
          create: (_) {
            CookieRequest request = CookieRequest();
            return request;
          },
        ),
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'CS Corner',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: pastelBlue,
            primary: pastelBlue,
            secondary: blue,  
          ),

          appBarTheme: const AppBarTheme(
            backgroundColor: blue,
            foregroundColor: Colors.white, 
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: blue, 
              foregroundColor: Colors.white, 
            ),
          ),

          drawerTheme: const DrawerThemeData(
            backgroundColor: Colors.white,
          ),

          useMaterial3: true,
        ),
        home: const LoginPage(),
      ),
    );
  }
}