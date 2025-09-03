# Ecommerce Flutter

A simple Ecommerce app using Flutter, Riverpod, and shared_preferences.

## Tech Stack
- Flutter (Material 3)
- Riverpod for state management (`flutter_riverpod`)
- `shared_preferences` for offline cart persistence
- `http` for network requests

## Features (V1.0)
- Splash Screen with timed navigation
- Dashboard with products fetched from DummyJSON and infinite scroll
- Add to Cart, Increment/Decrement, Remove item, Clear cart
- Cart badge count on AppBar
- Offline cart persistence via `shared_preferences`

## Getting Started
```bash
cd ecommerce_flutter
flutter pub get
flutter run
```

## Structure
```
lib/
  app.dart
  main.dart
  core/
    models/
      product.dart
      cart_item.dart
    repositories/
      product_repository.dart
    services/
      api_client.dart
    storage/
      cart_storage.dart
  features/
    splash/
      splash_screen.dart
    products/
      dashboard_screen.dart
      providers/
        product_list_provider.dart
      widgets/
        product_card.dart
    cart/
      cart_screen.dart
      providers/
        cart_provider.dart
```

## Notes
- Product list is paginated with `limit=20` and lazy-loads when near the bottom.
- Cart operations work offline and persist between app restarts.
