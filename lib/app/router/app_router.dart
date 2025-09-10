import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/pages/todo/home_page.dart';

/// Simple and clean GoRouter implementation
class AppRouter {
  // Private constructor to prevent instantiation
  AppRouter._();

  // Single instance of the router
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/',
        builder: (final context, final state) => const HomePage(),
      ),
      // Add more routes dynamically as needed
    ],
    errorBuilder: (final context, final state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found: ${state.uri}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
