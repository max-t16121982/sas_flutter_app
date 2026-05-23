import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/transactions.dart';

class GstReportsScreen extends ConsumerWidget {
  const GstReportsScreen({super.key});

  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = GstSummary(totalCgst: 22500, totalSgst: 22500, totalIgst: 10800, totalTax: 55800, salesTax: 37800, purchaseTax: 18000, netLiability: 19800);

    return SasScreenShell(
      title: 'GST Reports',
      icon: Icons.pie_chart,
      actions: [
        IconButton(icon: const Icon(Icons.picture_as_pdf, color: Colors.white), onPressed: () {}, tooltip: 'Export PDF'),
      ],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Summary Cards
            Row(
              children: [
                _card('Total CGST', summary.totalCgst, Icons.account_balance, Colors.blue),
                const SizedBox(width: 12),
                _card('Total SGST', summary.totalSgst, Icons.account_balance, Colors.green),
                const SizedBox(width: 12),
                _card('Total IGST', summary.totalIgst, Icons.account_balance, Colors.purple),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _card('Sales Tax', summary.salesTax, Icons.trending_up, Colors.teal),
                const SizedBox(width: 12),
                _card('Purchase Tax (ITC)', summary.purchaseTax, Icons.shopping_cart, Colors.orange),
                const SizedBox(width: 12),
                _card('Net Liability', summary.netLiability, Icons.gavel, Colors.red),
              ],
            ),
            const SizedBox(height: 24),
            // Detailed Breakdown
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('GST Tax Breakdown', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 16)),
                    const Divider(),
                    _breakdownRow('Output CGST (Sales)', summary.totalCgst, Colors.blue),
                    _breakdownRow('Output SGST (Sales)', summary.totalSgst, Colors.green),
                    _breakdownRow('Output IGST (Sales)', summary.totalIgst, Colors.purple),
                    const Divider(),
                    _breakdownRow('Total Output Tax', summary.salesTax, Colors.teal, bold: true),
                    const SizedBox(height: 8),
                    _breakdownRow('Input CGST (Purchase)', -summary.purchaseTax * 0.45, Colors.blue),
                    _breakdownRow('Input SGST (Purchase)', -summary.purchaseTax * 0.45, Colors.green),
                    _breakdownRow('Input IGST (Purchase)', -summary.purchaseTax * 0.1, Colors.purple),
                    const Divider(),
                    _breakdownRow('Total Input Tax (ITC)', -summary.purchaseTax, Colors.orange, bold: true),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF1e3c72), Color(0xFF2a5298)]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Net GST Payable', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text(_fmtAmt(summary.netLiability), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(String title, double value, IconData icon, Color color) {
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
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 8),
            Text(title, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(_fmtAmt(value), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _breakdownRow(String label, double amount, Color color, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
          Text(_fmtAmt(amount.abs()), style: TextStyle(fontSize: 13, fontWeight: bold ? FontWeight.bold : FontWeight.w500, color: amount < 0 ? Colors.green[700] : color)),
        ],
      ),
    );
  }
}
