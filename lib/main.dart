import 'package:flutter/material.dart';
import 'screens/catalogo_screen.dart';

void main() {
  runApp(const GuiaWebApp());
}

class GuiaWebApp extends StatelessWidget {
  const GuiaWebApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GUIA WEB',
      debugShowCheckedModeBanner: false,
      home: CatalogoScreen(),
    );
  }
}
