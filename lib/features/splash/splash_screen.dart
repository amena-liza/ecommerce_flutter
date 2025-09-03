import 'dart:async';

import 'package:flutter/material.dart';

import '../products/dashboard_screen.dart';

/// Simple splash screen with app logo and timed navigation to dashboard.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String routeName = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(DashboardScreen.routeName);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.storefront, size: 96, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text('Ecommerce Flutter', style: Theme.of(context).textTheme.headlineSmall),
          ],
        ),
      ),
    );
  }
}
