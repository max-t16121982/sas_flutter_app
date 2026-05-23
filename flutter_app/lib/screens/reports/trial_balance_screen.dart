import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/transactions.dart';

final _demoTrialBalance = [
  TrialBalanceRow(accountName: 'Cash A/c', groupName: 'Assets', debit: 124840, credit: 0),
  TrialBalanceRow(accountName: 'Bank A/c', groupName: 'Assets', debit: 350000, credit: 0),
  TrialBalanceRow(accountName: 'Stock-in-Hand', groupName: 'Assets', debit: 180000, credit: 0),
  TrialBalanceRow(accountName: 'Furniture A/c', groupName: 'Assets', debit: 25000, credit: 0),
  TrialBalanceRow(accountName: 'Machinery A/c', groupName: 'Assets', debit: 200000, credit: 0),
  TrialBalanceRow(accountName: 'Patel & Sons', groupName: 'Sundry Debtors', debit: 76700, credit: 0),
  TrialBalanceRow(accountName: 'Singh Enterprises', groupName: 'Sundry Debtors', debit: 53840, credit: 0),
  TrialBalanceRow(accountName: 'ABC Textiles', groupName: 'Sundry Creditors', debit: 0, credit: 59000),
  TrialBalanceRow(accountName: 'XYZ Fabrics', groupName: 'Sundry Creditors', debit: 0, credit: 88500),
  TrialBalanceRow(accountName: 'Capital A/c', groupName: 'Capital', debit: 0, credit: 500000),
  TrialBalanceRow(accountName: 'Sales A/c', groupName: 'Income', debit: 0, credit: 450000),
  TrialBalanceRow(accountName: 'Purchase A/c', groupName: 'Expense', debit: 250000, credit: 0),
  TrialBalanceRow(accountName: 'Rent A/c', groupName: 'Expense', debit: 40000, credit: 0),
  TrialBalanceRow(accountName: 'Salary A/c', groupName: 'Expense', debit: 60000, credit: 0),
  TrialBalanceRow(accountName: 'Depreciation A/c', groupName: 'Expense', debit: 15000, credit: 0),
  TrialBalanceRow(accountName: 'Interest Paid A/c', groupName: 'Expense', debit: 8000, credit: 0),
  TrialBalanceRow(accountName: 'CGST Input', groupName: 'Assets', debit: 22500, credit: 0),
  TrialBalanceRow(accountName: 'SGST Input', groupName: 'Assets', debit: 22500, credit: 0),
  TrialBalanceRow(accountName: 'CGST Output', groupName: 'Liabilities', debit: 0, credit: 27000),
  TrialBalanceRow(accountName: 'SGST Output', groupName: 'Liabilities', debit: 0, credit: 27000),
  TrialBalanceRow(accountName: 'Loan A/c', groupName: 'Liabilities', debit: 0, credit: 277880),
];

class TrialBalanceScreen extends ConsumerWidget {
  const TrialBalanceScreen({super.key});

  String _fmtAmt(double a) => a == 0 ? '-' : '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalDebit = _demoTrialBalance.fold(0.0, (sum, r) => sum + r.debit);
    final totalCredit = _demoTrialBalance.fold(0.0, (sum, r) => sum + r.credit);

    return SasScreenShell(
      title: 'Trial Balance',
      icon: Icons.balance,
      actions: [
        IconButton(icon: const Icon(Icons.picture_as_pdf, color: Colors.white), onPressed: () {}, tooltip: 'Export PDF'),
      ],
      body: Card(
        elevation: 2,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(const Color(0xFF1e3c72).withValues(alpha: 0.05)),
                    headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 13),
                    dataTextStyle: const TextStyle(fontSize: 13, color: Colors.black87),
                    columns: const [
                      DataColumn(label: Text('ACCOUNT NAME')),
                      DataColumn(label: Text('GROUP')),
                      DataColumn(label: Text('DEBIT (₹)')),
                      DataColumn(label: Text('CREDIT (₹)')),
                    ],
                    rows: _demoTrialBalance.map((r) => DataRow(cells: [
                      DataCell(Text(r.accountName, style: const TextStyle(fontWeight: FontWeight.w500))),
                      DataCell(Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFF1e3c72).withValues(alpha: 0.08), borderRadius: BorderRadius.circular(8)),
                        child: Text(r.groupName, style: const TextStyle(fontSize: 11)),
                      )),
                      DataCell(Text(_fmtAmt(r.debit), style: TextStyle(color: r.debit > 0 ? Colors.green[700] : null))),
                      DataCell(Text(_fmtAmt(r.credit), style: TextStyle(color: r.credit > 0 ? Colors.red[700] : null))),
                    ])).toList(),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1e3c72).withValues(alpha: 0.05),
                borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('TOTAL', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 14)),
                  Row(children: [
                    Text('Debit: ₹${totalDebit.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green[700], fontSize: 14)),
                    const SizedBox(width: 32),
                    Text('Credit: ₹${totalCredit.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red[700], fontSize: 14)),
                    const SizedBox(width: 16),
                    Icon(totalDebit == totalCredit ? Icons.check_circle : Icons.warning, color: totalDebit == totalCredit ? Colors.green : Colors.orange, size: 20),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
