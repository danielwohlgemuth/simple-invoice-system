
class Invoice {
  final String company;
  final String invoiceNumber;

  const Invoice({
    required this.company,
    required this.invoiceNumber,
  });
}

class InvoiceService {
  static Future<List<Invoice>> getInvoices() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return const [
      Invoice(company: 'ACME', invoiceNumber: '001-003-0000001'),
      Invoice(company: 'Enterprise', invoiceNumber: '001-001-0000002'),
      Invoice(company: 'ACME', invoiceNumber: '001-003-0000003'),
    ];
  }

  static Future<Invoice?> getInvoice(String invoiceNumber) async {
    await Future.delayed(const Duration(milliseconds: 500));

    for (var invoice in await getInvoices()) {
      if (invoice.invoiceNumber == invoiceNumber) {
        return invoice;
      }
    };
    return null;
  }
}
