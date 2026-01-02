import 'package:flutter/material.dart';
import 'package:frontend/invoice_detail.dart';

class Invoice {
  final String company;
  final String invoiceNumber;

  const Invoice({
    required this.company,
    required this.invoiceNumber,
  });
}

class InvoiceListPage extends StatefulWidget {
  const InvoiceListPage({super.key});

  @override
  State<InvoiceListPage> createState() => _InvoiceListPageState();
}

class _InvoiceListPageState extends State<InvoiceListPage> {
  final List<Invoice> invoices = const [
    Invoice(company: 'ACME', invoiceNumber: '001-003-0000001'),
    Invoice(company: 'Enterprise', invoiceNumber: '001-001-0000002'),
    Invoice(company: 'ACME', invoiceNumber: '001-003-0000003'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Invoice List'),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DataTable(
            columns: const <DataColumn>[
              DataColumn(
                label: Expanded(
                  child: Text('Company'),
                ),
              ),
              DataColumn(
                label: Expanded(
                  child: Text('Invoice Number'),
                ),
              ),
              DataColumn(
                label: Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Detail'),
                    ],
                  ),
                ),
              ),
            ],
            rows: invoices.map((invoice) => DataRow(
              cells: <DataCell>[
                DataCell(Text(invoice.company)),
                DataCell(Text(invoice.invoiceNumber)),
                DataCell(ElevatedButton(onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const InvoiceDetailPage(),
                    ),
                  );
                }, child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('View'),
                  ],
                ))),
              ],
            )).toList(),
          ),
        ],
      ),
    );
  }
}