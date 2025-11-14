// lib/services/product_service.dart
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static const int backendPort = 8080;

  // URL base según la plataforma
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:$backendPort';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:$backendPort'; // desde el emulador Android
    } else {
      return 'http://localhost:$backendPort';
    }
  }

  // Obtener lista de productos
  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/productos'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonData = json.decode(response.body);
      return jsonData.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  // Añadir un producto
  static Future<Product> addProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$baseUrl/productos'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(product.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to add product: ${response.statusCode}');
    }
  }

  // Eliminar un producto
  static Future<void> deleteProduct(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/productos/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete product: ${response.statusCode}');
    }
  }
}
