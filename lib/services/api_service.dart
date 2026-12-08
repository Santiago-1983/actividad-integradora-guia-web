import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';

class ApiService {
  Future<List<Producto>> getProductosGuiaWeb() async {
    final url = Uri.parse('https://dummyjson.com/products/category/laptops');
    final res = await http.get(url);
    final data = json.decode(res.body);
    List list = data['products'];
    return list.map((e) => Producto.fromJson(e)).toList();
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/producto.dart';

class ApiService {
  Future<List<Producto>> getProductosGuiaWeb() async {
    final url = Uri.parse('https://dummyjson.com/products/category/laptops');
    final res = await http.get(url);
    final data = json.decode(res.body);
    List list = data['products'];
    return list.map((e) => Producto.fromJson(e)).toList();
  }
}