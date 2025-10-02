// lib/api/product_api.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductApi {
  final String baseUrl =
      'https://interview.m.pw.test.wintpay.com/interview-mock-data';

  Future<List<Map<String, dynamic>>> fetchProducts({int page = 1}) async {
    final url = Uri.parse('$baseUrl/page-$page.json');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else if (response.statusCode == 404) {
      return [];
    } else {
      throw Exception(
        'Failed to fetch products. Status code: ${response.statusCode}',
      );
    }
  }
}
