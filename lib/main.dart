import 'package:flutter/material.dart';
import 'screens/catalogo_screen.dart';

void main() => runApp(GuiaWebApp());

class GuiaWebApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Actividad Integradora - Guia Web',
      home: CatalogoScreen(),
    );
  }
}