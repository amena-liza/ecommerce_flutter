import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

/// Entry point of the Ecommerce Flutter application.
/// Sets up Riverpod's ProviderScope and runs the Material 3 app.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: EcommerceApp()));
}
