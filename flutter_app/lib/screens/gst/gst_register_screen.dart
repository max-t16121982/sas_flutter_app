import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class _GstRegisterRow {
  final String month;
  final double salesCgst, salesSgst, salesIgst;
  final double purchaseCgst, purchaseSgst, purchaseIgst;
  double get totalSalesTax => salesCgst + salesSgst + salesIgst;
  double get totalPurchaseTax => purchaseCgst + purchaseSgst + purchaseIgst;
  double get netLiability => totalSalesTax - totalPurchaseTax;

  _GstRegisterRow({required this.month, required this.salesCgst, required this.salesSgst, required this.salesIgst, required this.purchaseCgst, required this.purchaseSgst, required this.purchaseIgst});
}

final _demoData = [
  _GstRegisterRow(month: 'Apr 2025', salesCgst: 5850, salesSgst: 5850, salesIgst: 0, purchaseCgst: 4500, purchaseSgst: 4500, purchaseIgst: 0),
  _GstRegisterRow(month: 'May 2025', salesCgst: 6200, salesSgst: 6200, salesIgst: 0, purchaseCgst: 4800, purchaseSgst: 4800, purchaseIgst: 0),
  _GstRegisterRow(month: 'Jun 2025', salesCgst: 7100, salesSgst: 7100, salesIgst: 0, purchaseCgst: 5200, purchaseSgst: 5200, purchaseIgst: 0),
  _GstRegisterRow(month: 'Jul 2025', salesCgst: 6800, salesSgst: 6800, salesIgst: 0, purchaseCgst: 5000, purchaseSgst: 5000, purchaseIgst: 0),
  _GstRegisterRow(month: 'Aug 2025', salesCgst: 7500, salesSgst: 7500, salesIgst: 0, purchaseCgst: 5500, purchaseSgst: 5500, purchaseIgst: 0),
  _GstRegisterRow(month: 'Sep 2025', salesCgst: 7920, salesSgst: 7920, salesIgst: 0, purchaseCgst: 5800, purchaseSgst: 5800, purchaseIgst: 0),
  _GstRegisterRow(month: 'Oct 2025', salesCgst: 8200, salesSgst: 8200, salesIgst: 0, purchaseCgst: 6100, purchaseSgst: 6100, purchaseIgst: 0),
  _GstRegisterRow(month: 'Nov 2025', salesCgst: 7600, salesSgst: 7600, salesIgst: 0, purchaseCgst: 5600, purchaseSgst: 5600, purchaseIgst: 0),
  _GstRegisterRow(month: 'Dec 2025', salesCgst: 8500, salesSgst: 8500, salesIgst: 0, purchaseCgst: 6300, purchaseSgst: 6300, purchaseIgst: 0),
  _GstRegisterRow(month: 'Jan 2026', salesCgst: 9000, salesSgst: 9000, salesIgst: 0, purchaseCgst: 6700, purchaseSgst: 6700, purchaseIgst: 0),
  _GstRegisterRow(month: 'Feb 2026', salesCgst: 8800, salesSgst: 8800, salesIgst: 0, purchaseCgst: 6500, purchaseSgst: 6500, purchaseIgst: 0),
  _GstRegisterRow(month: 'Mar 2026', salesCgst: 9500, salesSgst: 9500, salesIgst: 0, purchaseCgst: 7000, purchaseSgst: 7000, purchaseIgst: 0),
];

class GstRegisterScreen extends ConsumerWidget {
  const GstRegisterScreen({super.key});

  String _fmtAmt(double a) => '₹${a.toStringAsFixed(0)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalSalesTax = _demoData.fold(0.0, (sum, r) => sum + r.totalSalesTax);
    final totalPurchaseTax = _demoData.fold(0.0, (sum, r) => sum + r.totalPurchaseTax);
    final netLiability = totalSalesTax - totalPurchaseTax;

    return SasScreenShell(
      title: 'GST Register',
      icon: Icons.account_balance,
      body: Column(
        children: [
          // Summary Cards
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _summaryCard('Output Tax (Sales)', totalSalesTax, Colors.blue),
                const SizedBox(width: 12),
                _summaryCard('Input Tax (Purchase)', totalPurchaseTax, Colors.green),
                const SizedBox(width: 12),
                _summaryCard('Net GST Liability', netLiability, Colors.orange),
              ],
            ),
          ),
          // Table
          Expanded(
            child: Card(
              elevation: 2,
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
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
                      DataColumn(label: Text('MONTH')),
                      DataColumn(label: Text('SALES CGST')),
                      DataColumn(label: Text('SALES SGST')),
                      DataColumn(label: Text('SALES IGST')),
                      DataColumn(label: Text('PUR. CGST')),
                      DataColumn(label: Text('PUR. SGST')),
                      DataColumn(label: Text('PUR. IGST')),
                      DataColumn(label: Text('NET LIABILITY')),
                    ],
                    rows: _demoData.map((r) => DataRow(cells: [
                      DataCell(Text(r.month, style: const TextStyle(fontWeight: FontWeight.bold))),
                      DataCell(Text(_fmtAmt(r.salesCgst))),
                      DataCell(Text(_fmtAmt(r.salesSgst))),
                      DataCell(Text(_fmtAmt(r.salesIgst))),
                      DataCell(Text(_fmtAmt(r.purchaseCgst))),
                      DataCell(Text(_fmtAmt(r.purchaseSgst))),
                      DataCell(Text(_fmtAmt(r.purchaseIgst))),
                      DataCell(Text(_fmtAmt(r.netLiability), style: TextStyle(fontWeight: FontWeight.bold, color: r.netLiability >= 0 ? Colors.red[700] : Colors.green[700]))),
                    ])).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(String title, double value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(_fmtAmt(value), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}
