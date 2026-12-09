import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/producto.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});
  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  List<Producto> carritoVenta = [];
  List<Producto> carritoDevolucion = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F4F8),
      appBar: AppBar(
        backgroundColor: Color(0xFF0A1931),
        title: Text('GUIA WEB', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(Icons.shopping_cart, color: Colors.white), onPressed: () => _verCarrito("VENTA", carritoVenta)),
          IconButton(icon: Icon(Icons.replay_circle_filled, color: Colors.orange), onPressed: () => _verCarrito("DEVOLUCIÓN", carritoDevolucion)),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF0A1931), Color(0xFF185ADB)]),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(25), bottomRight: Radius.circular(25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('GUIA WEB - Computadoras', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('📞 Tel: 12345678', style: TextStyle(color: Colors.white)),
                Text('📧 Correo: ventas@guiaweb.com', style: TextStyle(color: Colors.white)),
                Text('📍 Guayaquil - Ecuador', style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Producto>>(
              future: ApiService().getProductosGuiaWeb(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
                var lista = snapshot.data!;
                return ListView.builder(
                  padding: EdgeInsets.all(12),
                  itemCount: lista.length,
                  itemBuilder: (context, i) {
                    var p = lista[i];
                    return Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      margin: EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(p.thumbnail ?? '', width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (_,__,___) => Icon(Icons.laptop))),
                        title: Text(p.title ?? 'Laptop Guia Web', style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("\$${p.price}"),
                        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                          IconButton(icon: Icon(Icons.add_shopping_cart, color: Colors.blue), onPressed: () { setState(() => carritoVenta.add(p)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Agregado a VENTA'))); }),
                          IconButton(icon: Icon(Icons.undo, color: Colors.orange), onPressed: () { setState(() => carritoDevolucion.add(p)); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Agregado a DEVOLUCIÓN'))); }),
                        ]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _verCarrito(String tipo, List<Producto> lista) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text('Carrito de $tipo (${lista.length})'),
      content: SizedBox(width: 300, height: 300, child: lista.isEmpty ? Text('Vacío') : ListView(children: lista.map((e) => ListTile(title: Text(e.title ?? ''), subtitle: Text("\$${e.price}"))).toList())),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Cerrar'))],
    ));
  }
}
