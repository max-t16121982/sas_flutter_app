import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoReturns = [
  GstVoucher(id: 1, companyId: 1, voucherNo: 'SR-001', date: DateTime(2025, 10, 18), partyName: 'Patel & Sons', financialYear: '2025-2026', totalAmount: 8000, cgst: 720, sgst: 720, igst: 0, grandTotal: 9440),
  GstVoucher(id: 2, companyId: 1, voucherNo: 'SR-002', date: DateTime(2025, 11, 12), partyName: 'Kumar Trading Co', financialYear: '2025-2026', totalAmount: 5500, cgst: 495, sgst: 495, igst: 0, grandTotal: 6490),
];

class SalesReturnScreen extends ConsumerStatefulWidget {
  const SalesReturnScreen({super.key});
  @override
  ConsumerState<SalesReturnScreen> createState() => _SalesReturnScreenState();
}

class _SalesReturnScreenState extends ConsumerState<SalesReturnScreen> {
  String _search = '';

  List<GstVoucher> get _filtered => _demoReturns
      .where((r) => r.voucherNo.toLowerCase().contains(_search.toLowerCase()) || r.partyName.toLowerCase().contains(_search.toLowerCase()))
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
          title: 'Add Sales Return',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Return No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Total Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sales Return added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Sales Return',
      icon: Icons.assignment_return_outlined,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Return',
      body: SasDataCard(
        searchHint: 'Search returns...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('RETURN NO')),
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
          final r = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(r.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(r.date))),
            DataCell(Text(r.partyName)),
            DataCell(Text(_fmtAmt(r.totalAmount))),
            DataCell(Text(_fmtAmt(r.cgst))),
            DataCell(Text(_fmtAmt(r.sgst))),
            DataCell(Text(_fmtAmt(r.grandTotal), style: const TextStyle(fontWeight: FontWeight.bold))),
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
