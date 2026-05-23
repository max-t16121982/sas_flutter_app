import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoChallan = [
  SimpleVoucher(id: 1, companyId: 1, voucherNo: 'PCH-001', date: DateTime(2025, 10, 8), partyName: 'ABC Textiles', financialYear: '2025-2026', totalAmount: 48000),
  SimpleVoucher(id: 2, companyId: 1, voucherNo: 'PCH-002', date: DateTime(2025, 10, 18), partyName: 'XYZ Fabrics', financialYear: '2025-2026', totalAmount: 72000),
  SimpleVoucher(id: 3, companyId: 1, voucherNo: 'PCH-003', date: DateTime(2025, 11, 5), partyName: 'Mehta Traders', financialYear: '2025-2026', totalAmount: 30000),
];

class PurchaseChallanScreen extends ConsumerStatefulWidget {
  const PurchaseChallanScreen({super.key});
  @override
  ConsumerState<PurchaseChallanScreen> createState() => _PurchaseChallanScreenState();
}

class _PurchaseChallanScreenState extends ConsumerState<PurchaseChallanScreen> {
  String _search = '';

  List<SimpleVoucher> get _filtered => _demoChallan
      .where((c) => c.voucherNo.toLowerCase().contains(_search.toLowerCase()) || c.partyName.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final voucherCtrl = TextEditingController();
        final partyCtrl = TextEditingController();
        final amountCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Purchase Challan',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Challan No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Total Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Purchase Challan added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Purchase Challan',
      icon: Icons.receipt_long,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Challan',
      body: SasDataCard(
        searchHint: 'Search challans...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('CHALLAN NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('TOTAL AMOUNT')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final c = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(c.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(c.date))),
            DataCell(Text(c.partyName)),
            DataCell(Text(_fmtAmt(c.totalAmount))),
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
