import 'package:flutter/material.dart';
import 'package:flutter_application_5/screen/menu.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hoja de Vida',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const Menu(),
    );
  }
}
