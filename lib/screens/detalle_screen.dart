import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/carrito.dart';

class DetalleScreen extends StatelessWidget {
  final Producto producto;

  const DetalleScreen({super.key, required this.producto});

  Widget fila(String titulo, String valor) {
    if (valor == 'No aplica') {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(valor)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(producto.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Image.network(
              producto.imagen,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) =>
                  const Icon(Icons.laptop, size: 100, color: Colors.deepPurple),
            ),
            Center(
              child: Text(
                producto.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Center(
              child: Text(
                '\$${producto.precio}',
                style: const TextStyle(fontSize: 20, color: Colors.green),
              ),
            ),
            const SizedBox(height: 16),
            fila('Memoria RAM:', producto.ram),
            fila('Disco:', producto.disco),
            fila('Procesador:', producto.procesador),
            fila('Pantalla:', producto.pantalla),
            fila('Bateria:', producto.bateria),
            fila('Peso:', producto.peso),
            fila('Sistema:', producto.sistema),
            fila('Garantia:', producto.garantia),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Carrito.instance.agregar(producto);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Agregado al carrito')),
                );
              },
              child: const Text('Agregar al carrito'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Regresar al Menu Principal'),
            ),
          ],
        ),
      ),
    );
  }
}
