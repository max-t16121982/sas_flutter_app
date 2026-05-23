import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class _Gstr1Row {
  final String invoiceNo;
  final DateTime date;
  final String partyName;
  final String gstin;
  final double taxableValue;
  final double cgst;
  final double sgst;
  final double igst;
  final double total;
  _Gstr1Row({required this.invoiceNo, required this.date, required this.partyName, required this.gstin, required this.taxableValue, required this.cgst, required this.sgst, required this.igst, required this.total});
}

final _demoB2B = [
  _Gstr1Row(invoiceNo: 'SAL-001', date: DateTime(2025, 10, 8), partyName: 'Patel & Sons', gstin: '24AABCP1234A1Z5', taxableValue: 65000, cgst: 5850, sgst: 5850, igst: 0, total: 76700),
  _Gstr1Row(invoiceNo: 'SAL-002', date: DateTime(2025, 10, 22), partyName: 'Gupta Textiles', gstin: '27AABCG5678B2Z3', taxableValue: 42000, cgst: 3780, sgst: 3780, igst: 0, total: 49560),
  _Gstr1Row(invoiceNo: 'SAL-003', date: DateTime(2025, 11, 8), partyName: 'Singh Enterprises', gstin: '29AABCS9012C3Z1', taxableValue: 88000, cgst: 7920, sgst: 7920, igst: 0, total: 103840),
];

final _demoB2C = [
  _Gstr1Row(invoiceNo: 'SAL-004', date: DateTime(2025, 11, 20), partyName: 'Cash Sales', gstin: '-', taxableValue: 35000, cgst: 3150, sgst: 3150, igst: 0, total: 41300),
  _Gstr1Row(invoiceNo: 'SAL-005', date: DateTime(2025, 12, 5), partyName: 'Walk-in Customer', gstin: '-', taxableValue: 12000, cgst: 1080, sgst: 1080, igst: 0, total: 14160),
];

class Gstr1Screen extends ConsumerWidget {
  const Gstr1Screen({super.key});

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: SasScreenShell(
        title: 'GSTR-1 (Outward Supplies)',
        icon: Icons.upload_file,
        actions: [
          IconButton(icon: const Icon(Icons.download, color: Colors.white), onPressed: () {}, tooltip: 'Export'),
        ],
        body: Column(
          children: [
            Container(
              color: const Color(0xFF1e3c72).withValues(alpha: 0.05),
              child: const TabBar(
                labelColor: Color(0xFF1e3c72),
                unselectedLabelColor: Colors.grey,
                indicatorColor: Color(0xFF1e3c72),
                tabs: [
                  Tab(text: 'B2B Invoices'),
                  Tab(text: 'B2C Invoices'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildTable(_demoB2B),
                  _buildTable(_demoB2C),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTable(List<_Gstr1Row> data) {
    return Card(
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
              DataColumn(label: Text('PARTY')),
              DataColumn(label: Text('GSTIN')),
              DataColumn(label: Text('TAXABLE VALUE')),
              DataColumn(label: Text('CGST')),
              DataColumn(label: Text('SGST')),
              DataColumn(label: Text('IGST')),
              DataColumn(label: Text('TOTAL')),
            ],
            rows: data.map((r) => DataRow(cells: [
              DataCell(Text(r.invoiceNo, style: const TextStyle(fontWeight: FontWeight.bold))),
              DataCell(Text(_fmtDate(r.date))),
              DataCell(Text(r.partyName)),
              DataCell(Text(r.gstin, style: const TextStyle(fontSize: 11))),
              DataCell(Text(_fmtAmt(r.taxableValue))),
              DataCell(Text(_fmtAmt(r.cgst))),
              DataCell(Text(_fmtAmt(r.sgst))),
              DataCell(Text(_fmtAmt(r.igst))),
              DataCell(Text(_fmtAmt(r.total), style: const TextStyle(fontWeight: FontWeight.bold))),
            ])).toList(),
          ),
        ),
      ),
    );
  }
}
