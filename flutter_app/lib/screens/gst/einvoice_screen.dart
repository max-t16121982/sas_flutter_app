import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class _EinvoiceRow {
  final String invoiceNo;
  final DateTime date;
  final String partyName;
  final String gstin;
  final double total;
  final String irn;
  final String status;
  _EinvoiceRow({required this.invoiceNo, required this.date, required this.partyName, required this.gstin, required this.total, required this.irn, required this.status});
}

final _demoInvoices = [
  _EinvoiceRow(invoiceNo: 'SAL-001', date: DateTime(2025, 10, 8), partyName: 'Patel & Sons', gstin: '24AABCP1234A1Z5', total: 76700, irn: 'a1b2c3d4e5f6g7h8i9j0...', status: 'Generated'),
  _EinvoiceRow(invoiceNo: 'SAL-002', date: DateTime(2025, 10, 22), partyName: 'Gupta Textiles', gstin: '27AABCG5678B2Z3', total: 49560, irn: 'k1l2m3n4o5p6q7r8s9t0...', status: 'Generated'),
  _EinvoiceRow(invoiceNo: 'SAL-003', date: DateTime(2025, 11, 8), partyName: 'Singh Enterprises', gstin: '29AABCS9012C3Z1', total: 103840, irn: '', status: 'Pending'),
  _EinvoiceRow(invoiceNo: 'SAL-004', date: DateTime(2025, 12, 5), partyName: 'Kumar Trading Co', gstin: '24AABCK3456D4Z2', total: 64900, irn: '', status: 'Cancelled'),
];

class EinvoiceScreen extends ConsumerStatefulWidget {
  const EinvoiceScreen({super.key});
  @override
  ConsumerState<EinvoiceScreen> createState() => _EinvoiceScreenState();
}

class _EinvoiceScreenState extends ConsumerState<EinvoiceScreen> {
  String _search = '';

  List<_EinvoiceRow> get _filtered => _demoInvoices
      .where((e) => e.invoiceNo.toLowerCase().contains(_search.toLowerCase()) || e.partyName.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  Color _statusColor(String s) {
    switch (s) {
      case 'Generated': return Colors.green;
      case 'Cancelled': return Colors.red;
      default: return Colors.orange;
    }
  }

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'E-Invoice',
      icon: Icons.description,
      onAdd: () {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Generate IRN (connects to GST Portal)'), backgroundColor: Color(0xFF1e3c72)));
      },
      addButtonLabel: 'Generate IRN',
      body: SasDataCard(
        searchHint: 'Search e-invoices...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('INVOICE NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY')),
          DataColumn(label: Text('GSTIN')),
          DataColumn(label: Text('TOTAL')),
          DataColumn(label: Text('IRN')),
          DataColumn(label: Text('STATUS')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final inv = e.value;
          return DataRow(cells: [
            DataCell(Text(inv.invoiceNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(inv.date))),
            DataCell(Text(inv.partyName)),
            DataCell(Text(inv.gstin, style: const TextStyle(fontSize: 11))),
            DataCell(Text(_fmtAmt(inv.total), style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(SizedBox(width: 120, child: Text(inv.irn.isNotEmpty ? inv.irn : '-', overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11)))),
            DataCell(Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _statusColor(inv.status).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
              child: Text(inv.status, style: TextStyle(color: _statusColor(inv.status), fontWeight: FontWeight.bold, fontSize: 11)),
            )),
            DataCell(Row(children: [
              IconButton(icon: const Icon(Icons.qr_code, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}, tooltip: 'View QR'),
              IconButton(icon: const Icon(Icons.print, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}, tooltip: 'Print'),
              if (inv.status == 'Pending') IconButton(icon: const Icon(Icons.send, size: 18, color: Colors.green), onPressed: () {}, tooltip: 'Generate IRN'),
            ])),
          ]);
        }).toList(),
      ),
    );
  }
}
