import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/catalogo_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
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