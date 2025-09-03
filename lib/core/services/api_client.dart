import 'dart:convert';
import 'package:http/http.dart' as http;

/// Lightweight API client for DummyJSON endpoints.
class ApiClient {
  static const String _baseUrl = 'https://dummyjson.com';
  final http.Client _httpClient;

  ApiClient({http.Client? httpClient}) : _httpClient = httpClient ?? http.Client();

  /// Fetches products with offset-based pagination.
  /// Returns a map with keys: products(List), total(int), skip(int), limit(int)
  Future<Map<String, dynamic>> fetchProducts({required int limit, required int skip}) async {
    final uri = Uri.parse('$_baseUrl/products?limit=$limit&skip=$skip');
    final response = await _httpClient.get(uri);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body) as Map<String, dynamic>;
    }

    throw Exception('Failed to fetch products: ${response.statusCode}');
  }

  void dispose() {
    _httpClient.close();
  }
}
