import 'package:flutter/material.dart';

import '../models/producto.dart';
import '../services/favoritos_service.dart';

class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() => _FavoritosScreenState();
}

class _FavoritosScreenState extends State<FavoritosScreen> {
  final FavoritosService _favoritosService = FavoritosService();
  List<Producto> _favoritos = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarFavoritos();
  }

  Future<void> _cargarFavoritos() async {
    final favoritos = await _favoritosService.obtenerFavoritos();

    if (!mounted) return;

    setState(() {
      _favoritos = favoritos;
      _cargando = false;
    });
  }

  Future<void> _eliminarFavorito(Producto producto) async {
    await _favoritosService.alternarFavorito(producto);

    if (!mounted) return;

    setState(() {
      _favoritos.removeWhere((p) => p.id == producto.id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${producto.title} eliminado de favoritos')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis favoritos'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFFBBDEFB),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _favoritos.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 70),
                  SizedBox(height: 12),
                  Text(
                    'Todavia no tienes favoritos',
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _favoritos.length,
              itemBuilder: (context, index) {
                final producto = _favoritos[index];

                return Card(
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        producto.imagen,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.laptop, size: 40),
                      ),
                    ),
                    title: Text(producto.title),
                    subtitle: Text('\$${producto.precio}'),
                    trailing: IconButton(
                      tooltip: 'Eliminar de favoritos',
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () => _eliminarFavorito(producto),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
