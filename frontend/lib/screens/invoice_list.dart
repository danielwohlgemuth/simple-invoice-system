import 'package:flutter/material.dart';
import 'package:frontend/data/invoice.dart';
import 'package:frontend/widgets/invoice_service.dart';
import 'package:go_router/go_router.dart';

class InvoiceListScreen extends StatefulWidget {
  const InvoiceListScreen({super.key});

  @override
  State<InvoiceListScreen> createState() => _InvoiceListScreenState();
}

class _InvoiceListScreenState extends State<InvoiceListScreen> {
  List<Invoice> invoices = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInvoices();
  }

  Future<void> _loadInvoices() async {
    final loadedInvoices = await InvoiceService.getInvoices();
    setState(() {
      invoices = loadedInvoices;
      isLoading = false;
    });
  }

  void _handleViewDetail(String invoiceNumber) {
    context.go('/invoices/$invoiceNumber');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Invoice List'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Row(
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
                DataCell(ElevatedButton(onPressed: isLoading ? null : () {
                  _handleViewDetail(invoice.invoiceNumber);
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