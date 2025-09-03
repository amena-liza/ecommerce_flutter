import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/cart_item.dart';
import '../../../core/models/product.dart';
import '../../../core/storage/cart_storage.dart';

class CartState {
  final List<CartItem> items;

  const CartState({required this.items});

  factory CartState.empty() => const CartState(items: <CartItem>[]);

  num get total => items.fold<num>(0, (sum, item) => sum + item.totalPrice);
  int get count => items.fold<int>(0, (sum, item) => sum + item.quantity);
}

final cartStorageProvider = Provider<CartStorage>((ref) => CartStorage());

class CartNotifier extends StateNotifier<CartState> {
  final CartStorage _storage;

  CartNotifier(this._storage) : super(CartState.empty()) {
    _loadFromDisk();
  }

  Future<void> _loadFromDisk() async {
    final saved = await _storage.loadCart();
    state = CartState(items: saved);
  }

  Future<void> _persist() async {
    await _storage.saveCart(state.items);
  }

  Future<void> add(Product product) async {
    final index = state.items.indexWhere((e) => e.product.id == product.id);
    List<CartItem> updated;
    if (index >= 0) {
      final existing = state.items[index];
      updated = List<CartItem>.from(state.items)
        ..[index] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      updated = List<CartItem>.from(state.items)..add(CartItem(product: product, quantity: 1));
    }
    state = CartState(items: updated);
    await _persist();
  }

  Future<void> increment(int productId) async {
    final index = state.items.indexWhere((e) => e.product.id == productId);
    if (index < 0) return;
    final existing = state.items[index];
    final updated = List<CartItem>.from(state.items)
      ..[index] = existing.copyWith(quantity: existing.quantity + 1);
    state = CartState(items: updated);
    await _persist();
  }

  Future<void> decrement(int productId) async {
    final index = state.items.indexWhere((e) => e.product.id == productId);
    if (index < 0) return;
    final existing = state.items[index];
    if (existing.quantity <= 1) {
      remove(productId);
      return;
    }
    final updated = List<CartItem>.from(state.items)
      ..[index] = existing.copyWith(quantity: existing.quantity - 1);
    state = CartState(items: updated);
    await _persist();
  }

  Future<void> remove(int productId) async {
    final updated = state.items.where((e) => e.product.id != productId).toList();
    state = CartState(items: updated);
    await _persist();
  }

  Future<void> clear() async {
    state = CartState.empty();
    await _storage.clearCart();
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  final storage = ref.watch(cartStorageProvider);
  return CartNotifier(storage);
});
