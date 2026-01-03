import 'package:flutter/material.dart';
import 'package:frontend/invoice_detail.dart';
import 'package:frontend/invoice_service.dart';

class InvoiceListPage extends StatefulWidget {
  const InvoiceListPage({super.key});

  @override
  State<InvoiceListPage> createState() => _InvoiceListPageState();
}

class _InvoiceListPageState extends State<InvoiceListPage> {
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
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => InvoiceDetailPage(invoiceNumber: invoiceNumber),
      ),
    );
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