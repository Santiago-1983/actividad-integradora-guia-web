class Producto {
  final String id;
  final String title;
  final double precio;
  final String categoria;
  final String imagen;
  final String ram;
  final String disco;
  final String procesador;
  final String pantalla;
  final String bateria;
  final String peso;
  final String sistema;
  final String garantia;
  Producto({required this.id, required this.title, required this.precio, required this.categoria, this.imagen = '', this.ram = '', this.disco = '', this.procesador = '', this.pantalla = '', this.bateria = '', this.peso = '', this.sistema = '', this.garantia = ''});
}
