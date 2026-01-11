import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

import 'package:backend/endpoints/invoice.dart';
import 'test_database_service.dart';

void main() {
  group('Invoice Integration Tests', () {
    late IntegrationTestDatabaseService databaseService;
    late InvoiceEndpoint invoiceEndpoint;

    setUpAll(() async {
      databaseService = IntegrationTestDatabaseService();
      await databaseService.runMigrations();
      await databaseService.loadTestData();
      invoiceEndpoint = InvoiceEndpoint(databaseService: databaseService);
    });

    tearDownAll(() async {
      await databaseService.cleanupTestData();
    });

    group('getInvoiceList endpoint', () {
      test('returns success response with all invoices', () async {
        final request = Request('GET', Uri.parse('http://localhost/invoice'));

        final response = await invoiceEndpoint.getInvoiceList(request);

        expect(response.statusCode, 200);
        expect(response.headers['content-type'], 'application/json');

        final responseBody = jsonDecode(await response.readAsString());
        expect(responseBody['success'], true);
        expect(responseBody['invoices'], isA<List>());
        expect(responseBody['invoices'].length, 5);

        final firstInvoice = responseBody['invoices'][0];
        expect(firstInvoice['invoiceId'], isA<String>());
        expect(firstInvoice['companyName'], isA<String>());
        expect(firstInvoice['invoiceNumber'], isA<String>());
        expect(firstInvoice['amount'], isA<double>());
      });
    });

    group('getInvoiceDetail endpoint', () {
      test('returns success response when invoice found', () async {
        const invoiceId = '1';
        final request = Request(
          'GET',
          Uri.parse('http://localhost/invoice/$invoiceId'),
        );

        final response = await invoiceEndpoint.getInvoiceDetail(
          request,
          invoiceId,
        );

        expect(response.statusCode, 200);
        expect(response.headers['content-type'], 'application/json');

        final responseBody = jsonDecode(await response.readAsString());
        expect(responseBody['success'], true);
        expect(responseBody['invoice'], isNotNull);

        final invoice = responseBody['invoice'];
        expect(invoice['invoiceId'], invoiceId);
        expect(invoice['companyName'], 'Test Company A');
        expect(invoice['invoiceNumber'], '2024-001');
        expect(invoice['amount'], 1500.50);
      });

      test(
        'returns success response with message when invoice not found',
        () async {
          const invoiceId = '999';
          final request = Request(
            'GET',
            Uri.parse('http://localhost/invoice/$invoiceId'),
          );

          final response = await invoiceEndpoint.getInvoiceDetail(
            request,
            invoiceId,
          );

          expect(response.statusCode, 200);
          expect(response.headers['content-type'], 'application/json');

          final responseBody = jsonDecode(await response.readAsString());
          expect(responseBody['success'], false);
          expect(responseBody['invoice'], isNull);
          expect(responseBody['message'], 'Invoice not found');
        },
      );
    });
  });
}
