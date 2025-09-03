import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/product.dart';
import '../../../core/repositories/product_repository.dart';

/// Holds paginated product list state for infinite scrolling.
class ProductListState {
  final List<Product> products;
  final bool isLoading;
  final bool hasError;
  final bool hasMore;
  final int page;

  const ProductListState({
    required this.products,
    required this.isLoading,
    required this.hasError,
    required this.hasMore,
    required this.page,
  });

  factory ProductListState.initial() => const ProductListState(
        products: <Product>[],
        isLoading: false,
        hasError: false,
        hasMore: true,
        page: 0,
      );

  ProductListState copyWith({
    List<Product>? products,
    bool? isLoading,
    bool? hasError,
    bool? hasMore,
    int? page,
  }) {
    return ProductListState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
    );
  }
}

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

/// Paging constants
const int _pageSize = 20;

class ProductListNotifier extends StateNotifier<ProductListState> {
  final ProductRepository _repository;

  ProductListNotifier(this._repository) : super(ProductListState.initial());

  Future<void> refresh() async {
    state = ProductListState.initial().copyWith(isLoading: true);
    try {
      final result = await _repository.getProducts(limit: _pageSize, skip: 0);
      state = state.copyWith(
        products: result.items,
        isLoading: false,
        hasError: false,
        hasMore: result.items.length < result.total,
        page: 1,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false, hasError: true);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore) return;
    state = state.copyWith(isLoading: true);
    try {
      final skip = state.page * _pageSize;
      final result = await _repository.getProducts(limit: _pageSize, skip: skip);
      final combined = List<Product>.from(state.products)..addAll(result.items);
      final hasMore = combined.length < result.total;
      state = state.copyWith(
        products: combined,
        isLoading: false,
        hasError: false,
        hasMore: hasMore,
        page: state.page + 1,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false, hasError: true);
    }
  }
}

final productListProvider = StateNotifierProvider<ProductListNotifier, ProductListState>((ref) {
  final repo = ref.watch(productRepositoryProvider);
  final notifier = ProductListNotifier(repo);
  // Kick off initial load
  notifier.refresh();
  return notifier;
});
