import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/invoice_create.dart';
import 'screens/invoice_detail.dart';
import 'screens/invoice_list.dart';
import 'screens/login.dart';

Future<String?> redirect(BuildContext context, GoRouterState state) async {
  final prefs = SharedPreferencesAsync();
  final token = await prefs.getString('token');
  if (token == null && state.uri.toString() != '/') {
    return '/';
  }
  return null;
}

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (context, state) => LoginScreen(key: UniqueKey()),
      routes: <RouteBase>[
        GoRoute(
          path: 'invoice',
          builder: (context, state) => InvoiceListScreen(key: UniqueKey()),
          routes: <RouteBase>[
            GoRoute(
              path: 'create',
              builder: (context, state) =>
                  InvoiceCreateScreen(key: UniqueKey()),
            ),
            GoRoute(
              path: ':invoiceId',
              builder: (context, state) => InvoiceDetailScreen(
                key: UniqueKey(),
                invoiceId: state.pathParameters['invoiceId']!,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
  redirect: redirect,
);
