import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/producto.dart';
import 'detalle_screen.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});
  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  List<Producto> venta = [];
  List<Producto> devolucion = [];
  String buscar = "";
  Future<List<Producto>>? futuro;

  @override
  void initState() {
    super.initState();
    futuro = ApiService().getProductosGuiaWeb();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2F4F8),
      appBar: AppBar(
        backgroundColor: Color(0xFF0A1931),
        title: Text('GUIA WEB', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(Icons.shopping_cart, color: Colors.white), onPressed: () => _verCarrito("VENTA", venta)),
          IconButton(icon: Icon(Icons.replay_circle_filled, color: Colors.orange), onPressed: () => _verCarrito("DEVOLUCION", devolucion)),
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
                Text('GUIA WEB - Computadoras', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Text('Tel: 12345678', style: TextStyle(color: Colors.white)),
                Text('Correo: ventas@guiaweb.com', style: TextStyle(color: Colors.white)),
                SizedBox(height: 10),
                TextField(
                  decoration: InputDecoration(hintText: 'Buscar laptop...', filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)), prefixIcon: Icon(Icons.search)),
                  onChanged: (v) => setState(() => buscar = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Producto>>(
              future: futuro,
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());
                if (snap.hasError) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Error de conexion'), ElevatedButton(onPressed: () => setState(() => futuro = ApiService().getProductosGuiaWeb()), child: Text('Reintentar'))]));
                var lista = snap.data!.where((p) => p.title!.toLowerCase().contains(buscar.toLowerCase())).toList();
                return ListView.builder(
                  padding: EdgeInsets.all(12),
                  itemCount: lista.length,
                  itemBuilder: (context, i) {
                    var p = lista[i];
                    return Card(
                      child: ListTile(
                        leading: Image.network(p.thumbnail ?? '', width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Icon(Icons.laptop)),
                        title: Text(p.title ?? '', style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("\$${p.price}"),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetalleScreen(producto: p))),
                        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                          IconButton(icon: Icon(Icons.add_shopping_cart, color: Colors.blue), onPressed: () => setState(() => venta.add(p))),
                          IconButton(icon: Icon(Icons.undo, color: Colors.orange), onPressed: () => setState(() => devolucion.add(p))),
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
      title: Text('Carrito $tipo (${lista.length})'),
      content: SizedBox(width: 300, height: 300, child: lista.isEmpty ? Text('Vacio') : ListView(children: lista.map((e) => ListTile(title: Text(e.title ?? ''), subtitle: Text("\$${e.price}"))).toList())),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Cerrar'))],
    ));
  }
}