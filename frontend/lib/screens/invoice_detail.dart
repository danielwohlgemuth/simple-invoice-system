import '../data/invoice.dart';
import '../services/invoice.dart';
import '../widgets/baseappbar.dart';
import 'package:flutter/material.dart';

class InvoiceDetailScreen extends StatefulWidget {
  const InvoiceDetailScreen({super.key, required this.invoiceId});

  final String invoiceId;

  @override
  State<InvoiceDetailScreen> createState() => _InvoiceDetailScreenState();
}

class _InvoiceDetailScreenState extends State<InvoiceDetailScreen> {
  Invoice? invoice;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInvoices();
  }

  Future<void> _loadInvoices() async {
    final loadedInvoice = await InvoiceService().getInvoice(widget.invoiceId);
    setState(() {
      invoice = loadedInvoice?.invoice;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BaseAppBar(title: 'Invoice Detail'),
      body: Padding(
        padding: const EdgeInsets.only(top: 32),
        child: Center(
          child: isLoading
              ? CircularProgressIndicator()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (invoice == null)
                      Text('Invoice not found')
                    else ...[
                      Text('Company: ${invoice!.companyName}'),
                      Text('Invoice Number: ${invoice!.invoiceNumber}'),
                      Text('Amount: ${invoice!.amount.toString()}'),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
