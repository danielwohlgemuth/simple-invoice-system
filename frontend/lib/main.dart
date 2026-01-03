import 'package:flutter/material.dart';
import 'package:frontend/screens/invoice_detail.dart';
import 'package:frontend/screens/invoice_list.dart';
import 'package:frontend/screens/login.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const MyApp());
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
