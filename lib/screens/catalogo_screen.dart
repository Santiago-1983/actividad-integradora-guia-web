import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../services/carrito.dart';
import '../services/favoritos_service.dart';
import 'detalle_screen.dart';
import 'favoritos_screen.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});
  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  String busqueda = '';
  final FavoritosService _favoritosService = FavoritosService();
  Set<String> _idsFavoritos = {};

  @override
  void initState() {
    super.initState();
    _cargarFavoritos();
  }

  Future<void> _cargarFavoritos() async {
    final favoritos = await _favoritosService.obtenerFavoritos();

    if (!mounted) return;

    setState(() {
      _idsFavoritos = favoritos.map((p) => p.id).toSet();
    });
  }

  Future<void> _alternarFavorito(Producto producto) async {
    await _favoritosService.alternarFavorito(producto);

    if (!mounted) return;

    setState(() {
      if (_idsFavoritos.contains(producto.id)) {
        _idsFavoritos.remove(producto.id);
      } else {
        _idsFavoritos.add(producto.id);
      }
    });

    final agregado = _idsFavoritos.contains(producto.id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          agregado
              ? '${producto.title} agregado a favoritos'
              : '${producto.title} eliminado de favoritos',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _verFavoritos() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FavoritosScreen()),
    );

    if (mounted) {
      _cargarFavoritos();
    }
  }

  final List<Producto> productos = [
    Producto(
      id: '1',
      title: 'Apple MacBook Pro',
      precio: 1200,
      categoria: 'laptop',
      imagen:
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400',
      ram: '16GB',
      disco: 'SSD 512GB',
      procesador: 'Apple M2',
      pantalla: '14"',
      bateria: '18 horas',
      peso: '1.6 kg',
      sistema: 'macOS',
      garantia: '1 aÃ±o',
    ),
    Producto(
      id: '2',
      title: 'Asus Zenbook',
      precio: 950,
      categoria: 'laptop',
      imagen:
          'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400',
      ram: '16GB',
      disco: 'SSD 512GB',
      procesador: 'Intel i7',
      pantalla: '14"',
      bateria: '12 horas',
      peso: '1.3 kg',
      sistema: 'Windows 11',
      garantia: '1 aÃ±o',
    ),
    Producto(
      id: '3',
      title: 'Huawei Matebook',
      precio: 850,
      categoria: 'laptop',
      imagen:
          'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=400',
      ram: '16GB',
      disco: 'SSD 512GB',
      procesador: 'Intel i5',
      pantalla: '14"',
      bateria: '13 horas',
      peso: '1.4 kg',
      sistema: 'Windows 11',
      garantia: '1 aÃ±o',
    ),
    Producto(
      id: '4',
      title: 'Lenovo Yoga',
      precio: 900,
      categoria: 'laptop',
      imagen:
          'https://images.unsplash.com/photo-1587202372775-e229f172b9d7?w=400',
      ram: '16GB',
      disco: 'SSD 1TB',
      procesador: 'Ryzen 7',
      pantalla: '14"',
      bateria: '14 horas',
      peso: '1.5 kg',
      sistema: 'Windows 11',
      garantia: '1 aÃ±o',
    ),
    Producto(
      id: '5',
      title: 'Dell XPS',
      precio: 1100,
      categoria: 'laptop',
      imagen:
          'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=400',
      ram: '32GB',
      disco: 'SSD 1TB',
      procesador: 'Intel i7',
      pantalla: '15.6"',
      bateria: '15 horas',
      peso: '1.8 kg',
      sistema: 'Windows 11',
      garantia: '2 aÃ±os',
    ),
    Producto(
      id: '6',
      title: 'Mouse inalambrico',
      precio: 25,
      categoria: 'accesorio',
      imagen:
          'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=400',
      ram: 'No aplica',
      disco: 'No aplica',
      procesador: 'No aplica',
      pantalla: 'No aplica',
      bateria: '6 meses',
      peso: '0.1 kg',
      sistema: 'Compatible',
      garantia: '6 meses',
    ),
    Producto(
      id: '7',
      title: 'Teclado mecanico',
      precio: 45,
      categoria: 'accesorio',
      imagen:
          'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=400',
      ram: 'No aplica',
      disco: 'No aplica',
      procesador: 'No aplica',
      pantalla: 'No aplica',
      bateria: 'No aplica',
      peso: '0.8 kg',
      sistema: 'Compatible',
      garantia: '6 meses',
    ),
    Producto(
      id: '8',
      title: 'Disco duro externo 1TB',
      precio: 65,
      categoria: 'accesorio',
      imagen:
          'https://images.unsplash.com/photo-1597852074816-d933c7d2b988?w=400',
      ram: 'No aplica',
      disco: '1TB HDD',
      procesador: 'No aplica',
      pantalla: 'No aplica',
      bateria: 'No aplica',
      peso: '0.2 kg',
      sistema: 'Compatible',
      garantia: '1 aÃ±o',
    ),
    Producto(
      id: '9',
      title: 'Audifonos',
      precio: 30,
      categoria: 'accesorio',
      imagen:
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
      ram: 'No aplica',
      disco: 'No aplica',
      procesador: 'No aplica',
      pantalla: 'No aplica',
      bateria: '20 horas',
      peso: '0.2 kg',
      sistema: 'Compatible',
      garantia: '6 meses',
    ),
    Producto(
      id: '10',
      title: 'Mochila para laptop',
      precio: 35,
      categoria: 'accesorio',
      imagen: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
      ram: 'No aplica',
      disco: 'No aplica',
      procesador: 'No aplica',
      pantalla: '15.6"',
      bateria: 'No aplica',
      peso: '0.6 kg',
      sistema: 'No aplica',
      garantia: '6 meses',
    ),
    Producto(
      id: '11',
      title: 'Base con ventilador',
      precio: 28,
      categoria: 'accesorio',
      imagen:
          'https://images.unsplash.com/photo-1593640408182-31c70c8268f5?w=400',
      ram: 'No aplica',
      disco: 'No aplica',
      procesador: 'No aplica',
      pantalla: 'No aplica',
      bateria: 'No aplica',
      peso: '0.7 kg',
      sistema: 'Compatible',
      garantia: '6 meses',
    ),
  ];
  List<Producto> get filtrados => productos
      .where((p) => p.title.toLowerCase().contains(busqueda.toLowerCase()))
      .toList();
  void verCarrito() {
    showDialog(
      context: context,
      builder: (ctx) {
        return ValueListenableBuilder<List<CartItem>>(
          valueListenable: Carrito.instance.items,
          builder: (c, items, _) {
            return AlertDialog(
              insetPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 24,
              ),
              contentPadding: const EdgeInsets.all(12),
              title: const Text('Mi Carrito'),
              content: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.55,
                child: items.isEmpty
                    ? const Center(child: Text('Carrito vacio'))
                    : Column(
                        children: [
                          Expanded(
                            child: ListView(
                              children: items
                                  .map(
                                    (e) => ListTile(
                                      title: Text(e.p.title),
                                      subtitle: Text(
                                        '\$${e.p.precio} x ${e.cantidad} = \$${e.p.precio * e.cantidad}',
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.remove),
                                            onPressed: () =>
                                                Carrito.instance.restar(e.p.id),
                                          ),
                                          Text('${e.cantidad}'),
                                          IconButton(
                                            icon: const Icon(Icons.add),
                                            onPressed: () =>
                                                Carrito.instance.sumar(e.p.id),
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.delete,
                                              color: Colors.red,
                                            ),
                                            onPressed: () =>
                                                Carrito.instance.quitar(e.p.id),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                          Text(
                            'Total: \$${Carrito.instance.total}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Carrito.instance.vaciar(),
                  child: const Text('Vaciar carrito'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cerrar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget tarjeta(Producto p) {
    return Card(
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            p.imagen,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
            errorBuilder: (c, e, s) => const Icon(Icons.laptop, size: 40),
          ),
        ),
        title: Text(p.title),
        subtitle: Text('\$${p.precio} - ${p.procesador}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: _idsFavoritos.contains(p.id)
                  ? 'Quitar de favoritos'
                  : 'Agregar a favoritos',
              icon: Icon(
                _idsFavoritos.contains(p.id)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: _idsFavoritos.contains(p.id) ? Colors.red : Colors.grey,
              ),
              onPressed: () => _alternarFavorito(p),
            ),
            ElevatedButton(
              onPressed: () {
                Carrito.instance.agregar(p);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('${p.title} agregado')));
              },
              child: const Text('Agregar'),
            ),
          ],
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetalleScreen(producto: p)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final laptops = filtrados.where((p) => p.categoria == 'laptop').toList();
    final acc = filtrados.where((p) => p.categoria == 'accesorio').toList();
    return Scaffold(
      backgroundColor: const Color(0xFFBBDEFB),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text('GUIA WEB - Computadoras'),
        actions: [
          IconButton(
            tooltip: 'Mis favoritos',
            onPressed: _verFavoritos,
            icon: Stack(
              children: [
                const Icon(Icons.favorite),
                if (_idsFavoritos.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: CircleAvatar(
                      radius: 9,
                      backgroundColor: Colors.red,
                      child: Text(
                        '${_idsFavoritos.length}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          ValueListenableBuilder<List<CartItem>>(
            valueListenable: Carrito.instance.items,
            builder: (c, items, _) {
              final n = items.fold(0, (s, e) => s + e.cantidad);
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: verCarrito,
                  ),
                  if (n > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.red,
                        child: Text(
                          '$n',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Buscar...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                fillColor: Colors.white,
                filled: true,
              ),
              onChanged: (v) => setState(() => busqueda = v),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Laptops',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                ...laptops.map(tarjeta),
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Accesorios',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                ...acc.map(tarjeta),
                Container(
                  color: Colors.deepPurple,
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.only(top: 20),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contactanos',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Telefono: 123456789',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Correo: guiaweb@ecotec.edu.ec',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Direccion: Av. Principal, Guayaquil',
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        'Ciudad: Guayaquil - Ecuador',
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
