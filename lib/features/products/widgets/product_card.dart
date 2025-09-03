import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/product.dart';
import '../../cart/providers/cart_provider.dart';

/// Card widget displaying product info with add/increment/decrement controls.
class ProductCard extends ConsumerWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final qty = cart.items.firstWhere((e) => e.product.id == product.id, orElse: () =>
        // Sentinel item with quantity 0 when not found
        (null as dynamic))?.quantity ?? 0;

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: product.thumbnail.isNotEmpty
                ? Image.network(product.thumbnail, fit: BoxFit.cover)
                : const Icon(Icons.image_not_supported, size: 48),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(' 24${product.price}', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                if (qty == 0)
                  FilledButton(
                    onPressed: () => ref.read(cartProvider.notifier).add(product),
                    child: const Text('Add to Cart'),
                  )
                else
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () => ref.read(cartProvider.notifier).decrement(product.id),
                      ),
                      Text('$qty'),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => ref.read(cartProvider.notifier).increment(product.id),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
