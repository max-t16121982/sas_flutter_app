import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoPayments = [
  CashVoucher(id: 1, companyId: 1, voucherNo: 'PAY-001', date: DateTime(2025, 10, 8), partyName: 'ABC Textiles', financialYear: '2025-2026', amount: 30000, mode: 'bank'),
  CashVoucher(id: 2, companyId: 1, voucherNo: 'PAY-002', date: DateTime(2025, 10, 15), partyName: 'XYZ Fabrics', financialYear: '2025-2026', amount: 18000, mode: 'cash'),
  CashVoucher(id: 3, companyId: 1, voucherNo: 'PAY-003', date: DateTime(2025, 11, 5), partyName: 'Mehta Traders', financialYear: '2025-2026', amount: 45000, mode: 'cheque'),
  CashVoucher(id: 4, companyId: 1, voucherNo: 'PAY-004', date: DateTime(2025, 12, 1), partyName: 'Rent Expense', financialYear: '2025-2026', amount: 20000, mode: 'bank'),
];

class PaymentScreen extends ConsumerStatefulWidget {
  const PaymentScreen({super.key});
  @override
  ConsumerState<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends ConsumerState<PaymentScreen> {
  String _search = '';

  List<CashVoucher> get _filtered => _demoPayments
      .where((p) => p.voucherNo.toLowerCase().contains(_search.toLowerCase()) || p.partyName.toLowerCase().contains(_search.toLowerCase()))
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
          title: 'Add Payment',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Payment No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Payment',
      icon: Icons.payment,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Payment',
      body: SasDataCard(
        searchHint: 'Search payments...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('PAYMENT NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('AMOUNT')),
          DataColumn(label: Text('MODE')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final p = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(p.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(p.date))),
            DataCell(Text(p.partyName)),
            DataCell(Text(_fmtAmt(p.amount), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red))),
            DataCell(Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _modeColor(p.mode).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
              child: Text(p.mode.toUpperCase(), style: TextStyle(color: _modeColor(p.mode), fontWeight: FontWeight.bold, fontSize: 11)),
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
