import 'package:flutter/material.dart';
import 'login-page_manual.dart'; 
import 'login-page_ai.dart'; 
import 'dashboard-page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        brightness: Brightness.dark,
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.grey.shade800,
        ),
      ),
      debugShowCheckedModeBanner: false,

      initialRoute: '/ai', 

      routes: {
        '/': (context) => const LoginPageManual(),
        '/ai': (context) => const LoginPageAI(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}
