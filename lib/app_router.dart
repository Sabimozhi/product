import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/products/presentation/screens/product_list_screen.dart';

final router = GoRouter(
  initialLocation: '/products',

  routes: [
    // --- Auth Routes (Placeholders) ---
    // GoRoute(
    //   path: '/login',
    //   builder: (context, state) => const LoginScreen(),
    // ),
    // GoRoute(
    //   path: '/signup',
    //   builder: (context, state) => const SignupScreen(),
    // ),

    // --- Feature Routes (Your New Product Screen) ---
    GoRoute(
      path: '/products',
      // The builder returns the screen widget when this path is navigated to
      builder: (context, state) => const ProductListScreen(),
    ),
  ],

  // Optional: Add an error page for unhandled routes
  errorBuilder: (context, state) =>
      Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
);
