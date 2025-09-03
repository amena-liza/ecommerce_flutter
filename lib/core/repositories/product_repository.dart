import '../models/product.dart';
import '../services/api_client.dart';

/// Repository encapsulating product fetching logic with pagination mapping.
class ProductRepository {
  final ApiClient _apiClient;

  ProductRepository({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  /// Returns a tuple-like map with: items(List<Product>), total, skip, limit
  Future<({List<Product> items, int total, int skip, int limit})> getProducts({
    required int limit,
    required int skip,
  }) async {
    final raw = await _apiClient.fetchProducts(limit: limit, skip: skip);
    final productsJson = (raw['products'] as List).cast<Map<String, dynamic>>();
    final items = productsJson.map(Product.fromJson).toList();
    final total = raw['total'] as int? ?? items.length;
    final returnedSkip = raw['skip'] as int? ?? skip;
    final returnedLimit = raw['limit'] as int? ?? limit;
    return (items: items, total: total, skip: returnedSkip, limit: returnedLimit);
  }
}
