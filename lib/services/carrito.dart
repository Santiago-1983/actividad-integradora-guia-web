import 'package:flutter/foundation.dart';
import '../models/producto.dart';
class CartItem { final Producto p; int cantidad; CartItem(this.p, this.cantidad); }
class Carrito {
  static final Carrito instance = Carrito._();
  Carrito._();
  final ValueNotifier<List<CartItem>> items = ValueNotifier([]);
  int get totalCount => items.value.fold(0, (s, e) => s + e.cantidad);
  double get total => items.value.fold(0, (s, e) => s + e.p.precio * e.cantidad);
  void agregar(Producto p) {
    final l = List<CartItem>.from(items.value);
    final i = l.indexWhere((e) => e.p.id == p.id);
    if (i >= 0) { l[i].cantidad++; } else { l.add(CartItem(p, 1)); }
    items.value = l;
  }
  void sumar(String id) { final l = List<CartItem>.from(items.value); final i = l.indexWhere((e) => e.p.id == id); if (i >= 0) l[i].cantidad++; items.value = l; }
  void restar(String id) { final l = List<CartItem>.from(items.value); final i = l.indexWhere((e) => e.p.id == id); if (i >= 0) { l[i].cantidad--; if (l[i].cantidad <= 0) l.removeAt(i); } items.value = l; }
  void quitar(String id) { items.value = items.value.where((e) => e.p.id != id).toList(); }
  void vaciar() { items.value = []; }
}
