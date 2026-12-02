import 'package:nutrifood/models/product.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

class ProductService {
  static const _host = 'world.openfoodfacts.org';
  Future<Product> fetchProduct(String code) async {
    final uri = Uri.https(_host, '/api/v3/product/$code');
    final response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );
    if (response.statusCode != 200) {
      throw Exception('Erreur HTTP ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return Product.fromJson(data['product'] as Map<String, dynamic>);
  }
}
