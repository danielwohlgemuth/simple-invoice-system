import 'package:flutter/material.dart';
import 'package:frontend/screens/invoice_detail.dart';
import 'package:frontend/screens/invoice_list.dart';
import 'package:frontend/screens/login.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

Future<String?> _redirect(BuildContext context, GoRouterState state) async {
  final prefs = SharedPreferencesAsync();
  final isLoggedIn = await prefs.getBool('isLoggedIn') ?? false;
  debugPrint('isLoggedIn: $isLoggedIn');
  if (!isLoggedIn && state.path != '/') {
    return '/';
  }
  return null;
}

final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
      routes: <RouteBase>[
        GoRoute(
          path: 'invoices',
          builder: (context, state) => const InvoiceListScreen(),
          routes: <RouteBase>[
            GoRoute(
              path: ':invoiceNumber',
              builder: (context, state) => InvoiceDetailScreen(invoiceNumber: state.pathParameters['invoiceNumber']!),
            )
          ]
        ),
      ]
    ),
  ],
  redirect: _redirect,
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Simple Invoice System',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: _router,
    );
  }
}
