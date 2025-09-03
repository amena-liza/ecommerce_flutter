import 'package:flutter/material.dart';

import 'features/splash/splash_screen.dart';
import 'features/products/dashboard_screen.dart';
import 'features/cart/cart_screen.dart';

/// Root widget configuring Material 3 theme and navigation routes.
class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ecommerce Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.teal,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        DashboardScreen.routeName: (_) => const DashboardScreen(),
        CartScreen.routeName: (_) => const CartScreen(),
      },
    );
  }
}
