import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/transactions.dart';

final _demoLedger = [
  LedgerEntry(date: DateTime(2025, 4, 1), voucherNo: 'OB', particular: 'Opening Balance', debit: 50000, credit: 0, balance: 50000),
  LedgerEntry(date: DateTime(2025, 10, 8), voucherNo: 'SAL-001', particular: 'Sales to Patel & Sons', debit: 76700, credit: 0, balance: 126700),
  LedgerEntry(date: DateTime(2025, 10, 10), voucherNo: 'PUR-001', particular: 'Purchase from ABC Textiles', debit: 0, credit: 59000, balance: 67700),
  LedgerEntry(date: DateTime(2025, 10, 22), voucherNo: 'SAL-002', particular: 'Sales to Gupta Textiles', debit: 49560, credit: 0, balance: 117260),
  LedgerEntry(date: DateTime(2025, 10, 20), voucherNo: 'PUR-002', particular: 'Purchase from XYZ Fabrics', debit: 0, credit: 88500, balance: 28760),
  LedgerEntry(date: DateTime(2025, 11, 1), voucherNo: 'REC-003', particular: 'Receipt from Singh Enterprises', debit: 50000, credit: 0, balance: 78760),
  LedgerEntry(date: DateTime(2025, 11, 8), voucherNo: 'SAL-003', particular: 'Sales to Singh Enterprises', debit: 103840, credit: 0, balance: 182600),
  LedgerEntry(date: DateTime(2025, 11, 5), voucherNo: 'PUR-003', particular: 'Purchase from Mehta Traders', debit: 0, credit: 37760, balance: 144840),
  LedgerEntry(date: DateTime(2025, 12, 1), voucherNo: 'PAY-004', particular: 'Rent Payment', debit: 0, credit: 20000, balance: 124840),
];

class LedgerScreen extends ConsumerStatefulWidget {
  const LedgerScreen({super.key});
  @override
  ConsumerState<LedgerScreen> createState() => _LedgerScreenState();
}

class _LedgerScreenState extends ConsumerState<LedgerScreen> {
  String _search = '';
  String _selectedAccount = 'All Accounts';
  final _accounts = ['All Accounts', 'Cash A/c', 'Bank A/c', 'Patel & Sons', 'ABC Textiles', 'Sales A/c', 'Purchase A/c'];

  List<LedgerEntry> get _filtered => _demoLedger
      .where((l) => l.particular.toLowerCase().contains(_search.toLowerCase()) || l.voucherNo.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String _fmtAmt(double a) => a == 0 ? '-' : '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final totalDebit = _filtered.fold(0.0, (sum, l) => sum + l.debit);
    final totalCredit = _filtered.fold(0.0, (sum, l) => sum + l.credit);

    return SasScreenShell(
      title: 'Ledger',
      icon: Icons.menu_book,
      actions: [
        IconButton(icon: const Icon(Icons.picture_as_pdf, color: Colors.white), onPressed: () {}, tooltip: 'Export PDF'),
        IconButton(icon: const Icon(Icons.table_chart, color: Colors.white), onPressed: () {}, tooltip: 'Export Excel'),
      ],
      body: Column(
        children: [
          // Filter Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedAccount,
                    decoration: InputDecoration(
                      labelText: 'Account',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                    items: _accounts.map((a) => DropdownMenuItem(value: a, child: Text(a, style: const TextStyle(fontSize: 13)))).toList(),
                    onChanged: (v) => setState(() => _selectedAccount = v!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _search = v),
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Table
          Expanded(
            child: Card(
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
                          headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 12),
                          dataTextStyle: const TextStyle(fontSize: 12, color: Colors.black87),
                          columns: const [
                            DataColumn(label: Text('DATE')),
                            DataColumn(label: Text('VOUCHER NO')),
                            DataColumn(label: Text('PARTICULAR')),
                            DataColumn(label: Text('DEBIT')),
                            DataColumn(label: Text('CREDIT')),
                            DataColumn(label: Text('BALANCE')),
                          ],
                          rows: _filtered.map((l) => DataRow(cells: [
                            DataCell(Text(_fmtDate(l.date))),
                            DataCell(Text(l.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
                            DataCell(Text(l.particular)),
                            DataCell(Text(_fmtAmt(l.debit), style: TextStyle(color: l.debit > 0 ? Colors.green[700] : null))),
                            DataCell(Text(_fmtAmt(l.credit), style: TextStyle(color: l.credit > 0 ? Colors.red[700] : null))),
                            DataCell(Text(_fmtAmt(l.balance), style: const TextStyle(fontWeight: FontWeight.bold))),
                          ])).toList(),
                        ),
                      ),
                    ),
                  ),
                  // Totals row
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1e3c72).withValues(alpha: 0.05),
                      borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('Total Debit: ${_fmtAmt(totalDebit)}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green[700], fontSize: 13)),
                        const SizedBox(width: 24),
                        Text('Total Credit: ${_fmtAmt(totalCredit)}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red[700], fontSize: 13)),
                        const SizedBox(width: 24),
                        Text('Balance: ${_fmtAmt(totalDebit - totalCredit)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
