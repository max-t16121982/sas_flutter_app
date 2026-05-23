import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoSales = [
  GstVoucher(id: 1, companyId: 1, voucherNo: 'SAL-001', date: DateTime(2025, 10, 8), partyName: 'Patel & Sons', financialYear: '2025-2026', totalAmount: 65000, cgst: 5850, sgst: 5850, igst: 0, grandTotal: 76700),
  GstVoucher(id: 2, companyId: 1, voucherNo: 'SAL-002', date: DateTime(2025, 10, 22), partyName: 'Gupta Textiles', financialYear: '2025-2026', totalAmount: 42000, cgst: 3780, sgst: 3780, igst: 0, grandTotal: 49560),
  GstVoucher(id: 3, companyId: 1, voucherNo: 'SAL-003', date: DateTime(2025, 11, 8), partyName: 'Singh Enterprises', financialYear: '2025-2026', totalAmount: 88000, cgst: 7920, sgst: 7920, igst: 0, grandTotal: 103840),
  GstVoucher(id: 4, companyId: 1, voucherNo: 'SAL-004', date: DateTime(2025, 12, 5), partyName: 'Kumar Trading Co', financialYear: '2025-2026', totalAmount: 55000, cgst: 4950, sgst: 4950, igst: 0, grandTotal: 64900),
  GstVoucher(id: 5, companyId: 1, voucherNo: 'SAL-005', date: DateTime(2025, 12, 20), partyName: 'Verma Fabrics', financialYear: '2025-2026', totalAmount: 72000, cgst: 6480, sgst: 6480, igst: 0, grandTotal: 84960),
];

class SalesScreen extends ConsumerStatefulWidget {
  const SalesScreen({super.key});
  @override
  ConsumerState<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends ConsumerState<SalesScreen> {
  String _search = '';

  List<GstVoucher> get _filtered => _demoSales
      .where((s) => s.voucherNo.toLowerCase().contains(_search.toLowerCase()) || s.partyName.toLowerCase().contains(_search.toLowerCase()))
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
          title: 'Add Sale',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Invoice No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Total Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sale added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Sales',
      icon: Icons.trending_up,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Sale',
      body: SasDataCard(
        searchHint: 'Search sales...',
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
          final s = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(s.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(s.date))),
            DataCell(Text(s.partyName)),
            DataCell(Text(_fmtAmt(s.totalAmount))),
            DataCell(Text(_fmtAmt(s.cgst))),
            DataCell(Text(_fmtAmt(s.sgst))),
            DataCell(Text(_fmtAmt(s.grandTotal), style: const TextStyle(fontWeight: FontWeight.bold))),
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
