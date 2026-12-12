import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/producto.dart';

class FavoritosService {
  static const String _claveFavoritos = 'favoritos_guiaweb';

  Future<List<Producto>> obtenerFavoritos() async {
    final prefs = await SharedPreferences.getInstance();
    final datos = prefs.getStringList(_claveFavoritos) ?? [];

    return datos.map((dato) {
      final json = jsonDecode(dato) as Map<String, dynamic>;
      return Producto.fromJson(json);
    }).toList();
  }

  Future<bool> esFavorito(String id) async {
    final favoritos = await obtenerFavoritos();
    return favoritos.any((producto) => producto.id == id);
  }

  Future<void> alternarFavorito(Producto producto) async {
    final prefs = await SharedPreferences.getInstance();
    final favoritos = await obtenerFavoritos();

    final existe = favoritos.any((p) => p.id == producto.id);

    if (existe) {
      favoritos.removeWhere((p) => p.id == producto.id);
    } else {
      favoritos.add(producto);
    }

    final datos = favoritos
        .map((producto) => jsonEncode(producto.toJson()))
        .toList();

    await prefs.setStringList(_claveFavoritos, datos);
  }
}
