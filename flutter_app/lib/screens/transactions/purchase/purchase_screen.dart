import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoPurchases = [
  GstVoucher(id: 1, companyId: 1, voucherNo: 'PUR-001', date: DateTime(2025, 10, 10), partyName: 'ABC Textiles', financialYear: '2025-2026', totalAmount: 50000, cgst: 4500, sgst: 4500, igst: 0, grandTotal: 59000),
  GstVoucher(id: 2, companyId: 1, voucherNo: 'PUR-002', date: DateTime(2025, 10, 20), partyName: 'XYZ Fabrics', financialYear: '2025-2026', totalAmount: 75000, cgst: 6750, sgst: 6750, igst: 0, grandTotal: 88500),
  GstVoucher(id: 3, companyId: 1, voucherNo: 'PUR-003', date: DateTime(2025, 11, 5), partyName: 'Mehta Traders', financialYear: '2025-2026', totalAmount: 32000, cgst: 2880, sgst: 2880, igst: 0, grandTotal: 37760),
  GstVoucher(id: 4, companyId: 1, voucherNo: 'PUR-004', date: DateTime(2025, 12, 1), partyName: 'Sharma Cloth House', financialYear: '2025-2026', totalAmount: 60000, cgst: 5400, sgst: 5400, igst: 0, grandTotal: 70800),
];

class PurchaseScreen extends ConsumerStatefulWidget {
  const PurchaseScreen({super.key});
  @override
  ConsumerState<PurchaseScreen> createState() => _PurchaseScreenState();
}

class _PurchaseScreenState extends ConsumerState<PurchaseScreen> {
  String _search = '';

  List<GstVoucher> get _filtered => _demoPurchases
      .where((p) => p.voucherNo.toLowerCase().contains(_search.toLowerCase()) || p.partyName.toLowerCase().contains(_search.toLowerCase()))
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
          title: 'Add Purchase',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Invoice No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Total Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Purchase added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Purchase',
      icon: Icons.shopping_bag,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Purchase',
      body: SasDataCard(
        searchHint: 'Search purchases...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('INVOICE NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('TOTAL')),
          DataColumn(label: Text('CGST')),
          DataColumn(label: Text('SGST')),
          DataColumn(label: Text('GRAND TOTAL')),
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
            DataCell(Text(_fmtAmt(p.totalAmount))),
            DataCell(Text(_fmtAmt(p.cgst))),
            DataCell(Text(_fmtAmt(p.sgst))),
            DataCell(Text(_fmtAmt(p.grandTotal), style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Row(children: [
              IconButton(icon: const Icon(Icons.visibility, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
              IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
              IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {}),
            ])),
          ]);
        }).toList(),
      ),
    );
  }
}
