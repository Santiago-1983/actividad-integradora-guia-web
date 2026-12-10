import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/carrito.dart';

class DetalleScreen extends StatelessWidget {
  final Producto producto;
  const DetalleScreen({super.key, required this.producto});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalle'), backgroundColor: Color(0xFF0A1931)),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(producto.thumbnail ?? '', height: 200, width: double.infinity, fit: BoxFit.cover),
            SizedBox(height: 10),
            Text(producto.title ?? '', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('\$${producto.price}', style: TextStyle(fontSize: 20, color: Colors.blue)),
            SizedBox(height: 10),
            Text('Laptop Guia Web - Guayaquil'),
            SizedBox(height: 10),
            Text('Tel: 12345678 - ventas@guiaweb.com'),
          ],
        ),
      ),
    );
  }
}

