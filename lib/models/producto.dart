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

  Producto({
    required this.id,
    required this.title,
    required this.precio,
    required this.categoria,
    this.imagen = '',
    this.ram = '',
    this.disco = '',
    this.procesador = '',
    this.pantalla = '',
    this.bateria = '',
    this.peso = '',
    this.sistema = '',
    this.garantia = '',
  });

  factory Producto.fromJson(Map<String, dynamic> json) {
    return Producto(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      precio: (json['price'] as num?)?.toDouble() ?? 0.0,
      categoria: json['category']?.toString() ?? '',
      imagen: json['thumbnail']?.toString() ?? '',
      ram: json['ram']?.toString() ?? '',
      disco: json['disco']?.toString() ?? '',
      procesador: json['procesador']?.toString() ?? '',
      pantalla: json['pantalla']?.toString() ?? '',
      bateria: json['bateria']?.toString() ?? '',
      peso: json['peso']?.toString() ?? '',
      sistema: json['sistema']?.toString() ?? '',
      garantia: json['garantia']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': precio,
      'category': categoria,
      'thumbnail': imagen,
      'ram': ram,
      'disco': disco,
      'procesador': procesador,
      'pantalla': pantalla,
      'bateria': bateria,
      'peso': peso,
      'sistema': sistema,
      'garantia': garantia,
    };
  }
}
