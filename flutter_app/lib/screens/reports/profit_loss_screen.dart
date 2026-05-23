import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class ProfitLossScreen extends ConsumerWidget {
  const ProfitLossScreen({super.key});

  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const income = [
      {'name': 'Sales A/c', 'amount': 450000.0},
      {'name': 'Interest Received', 'amount': 5000.0},
      {'name': 'Commission Received', 'amount': 3000.0},
      {'name': 'Discount Received', 'amount': 2000.0},
    ];

    const expenses = [
      {'name': 'Purchase A/c', 'amount': 250000.0},
      {'name': 'Salary A/c', 'amount': 60000.0},
      {'name': 'Rent A/c', 'amount': 40000.0},
      {'name': 'Depreciation A/c', 'amount': 15000.0},
      {'name': 'Interest Paid A/c', 'amount': 8000.0},
      {'name': 'Office Expenses', 'amount': 12000.0},
      {'name': 'Telephone', 'amount': 6000.0},
      {'name': 'Electricity', 'amount': 9000.0},
    ];

    final totalIncome = income.fold(0.0, (sum, i) => sum + (i['amount'] as double));
    final totalExpenses = expenses.fold(0.0, (sum, e) => sum + (e['amount'] as double));
    final netProfit = totalIncome - totalExpenses;

    return SasScreenShell(
      title: 'Profit & Loss',
      icon: Icons.show_chart,
      actions: [
        IconButton(icon: const Icon(Icons.picture_as_pdf, color: Colors.white), onPressed: () {}, tooltip: 'Export PDF'),
      ],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Net Profit Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: netProfit >= 0 ? [const Color(0xFF1e3c72), const Color(0xFF2a5298)] : [Colors.red[700]!, Colors.red[400]!]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(netProfit >= 0 ? 'Net Profit' : 'Net Loss', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(_fmtAmt(netProfit.abs()), style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Two column layout
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 700;
                final incomeCard = _buildSection('Income', income, totalIncome, Colors.green);
                final expenseCard = _buildSection('Expenses', expenses, totalExpenses, Colors.red);

                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: incomeCard),
                      const SizedBox(width: 16),
                      Expanded(child: expenseCard),
                    ],
                  );
                }
                return Column(children: [incomeCard, const SizedBox(height: 16), expenseCard]);
              },
            ),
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
            Row(
              children: [
                Icon(title == 'Income' ? Icons.arrow_circle_up : Icons.arrow_circle_down, color: color, size: 20),
                const SizedBox(width: 8),
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
              ],
            ),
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
                Text('Total $title', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color)),
                Text(_fmtAmt(total), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
