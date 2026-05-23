import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoJournals = [
  JournalVoucher(id: 1, companyId: 1, voucherNo: 'JV-001', date: DateTime(2025, 10, 10), financialYear: '2025-2026', debitAccount: 'Furniture A/c', creditAccount: 'Cash A/c', amount: 25000),
  JournalVoucher(id: 2, companyId: 1, voucherNo: 'JV-002', date: DateTime(2025, 10, 20), financialYear: '2025-2026', debitAccount: 'Bad Debts A/c', creditAccount: 'Patel & Sons', amount: 5000),
  JournalVoucher(id: 3, companyId: 1, voucherNo: 'JV-003', date: DateTime(2025, 11, 5), financialYear: '2025-2026', debitAccount: 'Depreciation A/c', creditAccount: 'Machinery A/c', amount: 15000),
  JournalVoucher(id: 4, companyId: 1, voucherNo: 'JV-004', date: DateTime(2025, 12, 1), financialYear: '2025-2026', debitAccount: 'Interest Paid A/c', creditAccount: 'Bank A/c', amount: 8000),
];

class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});
  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  String _search = '';

  List<JournalVoucher> get _filtered => _demoJournals
      .where((j) => j.voucherNo.toLowerCase().contains(_search.toLowerCase()) || j.debitAccount.toLowerCase().contains(_search.toLowerCase()) || j.creditAccount.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final voucherCtrl = TextEditingController();
        final debitCtrl = TextEditingController();
        final creditCtrl = TextEditingController();
        final amountCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Journal Entry',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Voucher No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Debit Account', controller: debitCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Credit Account', controller: creditCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Journal entry added (demo)'), backgroundColor: Color(0xFF1e3c72)));
            }
          },
        );
      },
    );
  }

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'Journal',
      icon: Icons.book,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Entry',
      body: SasDataCard(
        searchHint: 'Search journal entries...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('VOUCHER NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('DEBIT ACCOUNT')),
          DataColumn(label: Text('CREDIT ACCOUNT')),
          DataColumn(label: Text('AMOUNT')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final j = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(j.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(j.date))),
            DataCell(Text(j.debitAccount, style: const TextStyle(color: Colors.red))),
            DataCell(Text(j.creditAccount, style: const TextStyle(color: Colors.green))),
            DataCell(Text(_fmtAmt(j.amount), style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Row(children: [
              IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
              IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {}),
            ])),
          ]);
        }).toList(),
      ),
    );
  }
}
