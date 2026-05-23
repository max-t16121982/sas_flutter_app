import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class BalanceSheetScreen extends ConsumerWidget {
  const BalanceSheetScreen({super.key});

  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const assets = [
      {'name': 'Cash A/c', 'amount': 124840.0},
      {'name': 'Bank A/c', 'amount': 350000.0},
      {'name': 'Stock-in-Hand', 'amount': 180000.0},
      {'name': 'Sundry Debtors', 'amount': 130540.0},
      {'name': 'Furniture A/c', 'amount': 25000.0},
      {'name': 'Machinery A/c', 'amount': 185000.0},
      {'name': 'CGST Input', 'amount': 22500.0},
      {'name': 'SGST Input', 'amount': 22500.0},
    ];

    const liabilities = [
      {'name': 'Capital A/c', 'amount': 500000.0},
      {'name': 'Net Profit (P&L)', 'amount': 60000.0},
      {'name': 'Sundry Creditors', 'amount': 147500.0},
      {'name': 'CGST Output', 'amount': 27000.0},
      {'name': 'SGST Output', 'amount': 27000.0},
      {'name': 'Loan A/c', 'amount': 278880.0},
    ];

    final totalAssets = assets.fold(0.0, (sum, a) => sum + (a['amount'] as double));
    final totalLiabilities = liabilities.fold(0.0, (sum, l) => sum + (l['amount'] as double));

    return SasScreenShell(
      title: 'Balance Sheet',
      icon: Icons.account_balance,
      actions: [
        IconButton(icon: const Icon(Icons.picture_as_pdf, color: Colors.white), onPressed: () {}, tooltip: 'Export PDF'),
      ],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Summary
            Row(
              children: [
                _summaryTile('Total Assets', totalAssets, Colors.blue),
                const SizedBox(width: 12),
                _summaryTile('Total Liabilities', totalLiabilities, Colors.orange),
                const SizedBox(width: 12),
                _summaryTile('Difference', totalAssets - totalLiabilities, totalAssets == totalLiabilities ? Colors.green : Colors.red),
              ],
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 700;
                final assetsCard = _buildSection('Assets', assets, totalAssets, Colors.blue);
                final liabilitiesCard = _buildSection('Liabilities & Capital', liabilities, totalLiabilities, Colors.orange);

                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: assetsCard),
                      const SizedBox(width: 16),
                      Expanded(child: liabilitiesCard),
                    ],
                  );
                }
                return Column(children: [assetsCard, const SizedBox(height: 16), liabilitiesCard]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryTile(String title, double value, Color color) {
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
            const SizedBox(height: 4),
            Text(_fmtAmt(value), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Map<String, Object>> items, double total, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
            const Divider(),
            ...items.map((item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item['name'] as String, style: const TextStyle(fontSize: 13)),
                  Text(_fmtAmt(item['amount'] as double), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                ],
              ),
            )),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color)),
                Text(_fmtAmt(total), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
