import 'package:flutter/material.dart';
import 'package:admin_web/admin_web/main_page.dart';

void main() {
  runApp(const AdminWebApp());
}

class AdminWebApp extends StatelessWidget {
  const AdminWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Web Mirror',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        useMaterial3: false,
      ),
      home: const AdminWebMirrorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
