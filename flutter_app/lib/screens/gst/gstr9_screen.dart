import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class Gstr9Screen extends ConsumerWidget {
  const Gstr9Screen({super.key});

  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SasScreenShell(
      title: 'GSTR-9 (Annual Return)',
      icon: Icons.calendar_today,
      actions: [
        IconButton(icon: const Icon(Icons.download, color: Colors.white), onPressed: () {}, tooltip: 'Export PDF'),
      ],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _sectionCard('Part II — Outward Supplies', [
              _detailRow('B2B Supplies', 1800000),
              _detailRow('B2C Supplies', 420000),
              _detailRow('Credit/Debit Notes', -12500),
              _detailRow('Exempt Supplies', 95000),
              const Divider(),
              _detailRow('Total Outward Supplies', 2302500, bold: true),
            ]),
            const SizedBox(height: 16),
            _sectionCard('Part III — Inward Supplies', [
              _detailRow('Inward Supplies (Taxable)', 1500000),
              _detailRow('Inward Supplies (Import)', 0),
              _detailRow('Exempt Inward Supplies', 60000),
              const Divider(),
              _detailRow('Total Inward Supplies', 1560000, bold: true),
            ]),
            const SizedBox(height: 16),
            _sectionCard('Part IV — Tax Paid', [
              _taxRow('CGST', 162000, 135000, 27000),
              _taxRow('SGST', 162000, 135000, 27000),
              _taxRow('IGST', 10800, 10800, 0),
            ]),
            const SizedBox(height: 16),
            _sectionCard('Part V — Particulars of Transactions for Previous FY', [
              _detailRow('Amendments (+)', 5000),
              _detailRow('Amendments (-)', -3000),
              const Divider(),
              _detailRow('Net Adjustment', 2000, bold: true),
            ]),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1e3c72), Color(0xFF2a5298)]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Annual Tax Paid', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(_fmtAmt(54000), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 14)),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, double amount, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(_fmtAmt(amount), style: TextStyle(fontSize: 13, fontWeight: bold ? FontWeight.bold : FontWeight.normal, color: amount < 0 ? Colors.red : null)),
        ],
      ),
    );
  }

  Widget _taxRow(String head, double liability, double itc, double cash) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(head, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [const Text('Liability', style: TextStyle(fontSize: 10, color: Colors.grey)), Text(_fmtAmt(liability), style: const TextStyle(fontSize: 12))])),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [const Text('ITC', style: TextStyle(fontSize: 10, color: Colors.grey)), Text(_fmtAmt(itc), style: const TextStyle(fontSize: 12, color: Colors.green))])),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [const Text('Cash', style: TextStyle(fontSize: 10, color: Colors.grey)), Text(_fmtAmt(cash), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.red))])),
        ],
      ),
    );
  }
}
