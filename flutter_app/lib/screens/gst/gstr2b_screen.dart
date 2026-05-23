import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class _Gstr2bRow {
  final String invoiceNo;
  final DateTime date;
  final String supplierName;
  final String gstin;
  final double taxableValue;
  final double cgst, sgst, igst, total;
  final String status;
  _Gstr2bRow({required this.invoiceNo, required this.date, required this.supplierName, required this.gstin, required this.taxableValue, required this.cgst, required this.sgst, required this.igst, required this.total, required this.status});
}

final _demoData = [
  _Gstr2bRow(invoiceNo: 'INV-A001', date: DateTime(2025, 10, 10), supplierName: 'ABC Textiles', gstin: '24AABCA1234A1Z5', taxableValue: 50000, cgst: 4500, sgst: 4500, igst: 0, total: 59000, status: 'Matched'),
  _Gstr2bRow(invoiceNo: 'INV-X002', date: DateTime(2025, 10, 20), supplierName: 'XYZ Fabrics', gstin: '27AABCX5678B2Z3', taxableValue: 75000, cgst: 6750, sgst: 6750, igst: 0, total: 88500, status: 'Matched'),
  _Gstr2bRow(invoiceNo: 'INV-M003', date: DateTime(2025, 11, 5), supplierName: 'Mehta Traders', gstin: '24AABCM9012C3Z1', taxableValue: 32000, cgst: 2880, sgst: 2880, igst: 0, total: 37760, status: 'Pending'),
  _Gstr2bRow(invoiceNo: 'INV-S004', date: DateTime(2025, 12, 1), supplierName: 'Sharma Cloth House', gstin: '09AABCS3456D4Z2', taxableValue: 60000, cgst: 0, sgst: 0, igst: 10800, total: 70800, status: 'Mismatch'),
];

class Gstr2bScreen extends ConsumerWidget {
  const Gstr2bScreen({super.key});

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  Color _statusColor(String s) {
    switch (s) {
      case 'Matched': return Colors.green;
      case 'Mismatch': return Colors.red;
      default: return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SasScreenShell(
      title: 'GSTR-2B (Auto-Drafted ITC)',
      icon: Icons.download_outlined,
      actions: [
        IconButton(icon: const Icon(Icons.refresh, color: Colors.white), onPressed: () {}, tooltip: 'Refresh from GST Portal'),
      ],
      body: Card(
        elevation: 2,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(const Color(0xFF1e3c72).withValues(alpha: 0.05)),
              headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 12),
              dataTextStyle: const TextStyle(fontSize: 12, color: Colors.black87),
              columns: const [
                DataColumn(label: Text('INVOICE NO')),
                DataColumn(label: Text('DATE')),
                DataColumn(label: Text('SUPPLIER')),
                DataColumn(label: Text('GSTIN')),
                DataColumn(label: Text('TAXABLE')),
                DataColumn(label: Text('CGST')),
                DataColumn(label: Text('SGST')),
                DataColumn(label: Text('IGST')),
                DataColumn(label: Text('TOTAL')),
                DataColumn(label: Text('STATUS')),
              ],
              rows: _demoData.map((r) => DataRow(cells: [
                DataCell(Text(r.invoiceNo, style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Text(_fmtDate(r.date))),
                DataCell(Text(r.supplierName)),
                DataCell(Text(r.gstin, style: const TextStyle(fontSize: 11))),
                DataCell(Text(_fmtAmt(r.taxableValue))),
                DataCell(Text(_fmtAmt(r.cgst))),
                DataCell(Text(_fmtAmt(r.sgst))),
                DataCell(Text(_fmtAmt(r.igst))),
                DataCell(Text(_fmtAmt(r.total), style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: _statusColor(r.status).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                  child: Text(r.status, style: TextStyle(color: _statusColor(r.status), fontWeight: FontWeight.bold, fontSize: 11)),
                )),
              ])).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
