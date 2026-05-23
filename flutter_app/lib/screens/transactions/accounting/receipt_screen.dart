import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoReceipts = [
  CashVoucher(id: 1, companyId: 1, voucherNo: 'REC-001', date: DateTime(2025, 10, 5), partyName: 'Patel & Sons', financialYear: '2025-2026', amount: 25000, mode: 'bank'),
  CashVoucher(id: 2, companyId: 1, voucherNo: 'REC-002', date: DateTime(2025, 10, 12), partyName: 'Gupta Textiles', financialYear: '2025-2026', amount: 15000, mode: 'cash'),
  CashVoucher(id: 3, companyId: 1, voucherNo: 'REC-003', date: DateTime(2025, 11, 1), partyName: 'Singh Enterprises', financialYear: '2025-2026', amount: 50000, mode: 'cheque'),
  CashVoucher(id: 4, companyId: 1, voucherNo: 'REC-004', date: DateTime(2025, 11, 20), partyName: 'Kumar Trading Co', financialYear: '2025-2026', amount: 35000, mode: 'bank'),
];

class ReceiptScreen extends ConsumerStatefulWidget {
  const ReceiptScreen({super.key});
  @override
  ConsumerState<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends ConsumerState<ReceiptScreen> {
  String _search = '';

  List<CashVoucher> get _filtered => _demoReceipts
      .where((r) => r.voucherNo.toLowerCase().contains(_search.toLowerCase()) || r.partyName.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  Color _modeColor(String mode) {
    switch (mode) {
      case 'bank': return Colors.blue;
      case 'cheque': return Colors.purple;
      default: return Colors.green;
    }
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final voucherCtrl = TextEditingController();
        final partyCtrl = TextEditingController();
        final amountCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Receipt',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Receipt No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Receipt added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Receipt',
      icon: Icons.account_balance_wallet,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Receipt',
      body: SasDataCard(
        searchHint: 'Search receipts...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('RECEIPT NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('AMOUNT')),
          DataColumn(label: Text('MODE')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final r = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(r.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(r.date))),
            DataCell(Text(r.partyName)),
            DataCell(Text(_fmtAmt(r.amount), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green))),
            DataCell(Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _modeColor(r.mode).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
              child: Text(r.mode.toUpperCase(), style: TextStyle(color: _modeColor(r.mode), fontWeight: FontWeight.bold, fontSize: 11)),
            )),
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
