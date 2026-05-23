import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoCreditNotes = [
  GstVoucher(id: 1, companyId: 1, voucherNo: 'CN-001', date: DateTime(2025, 10, 15), partyName: 'Patel & Sons', financialYear: '2025-2026', totalAmount: 4000, cgst: 360, sgst: 360, igst: 0, grandTotal: 4720),
  GstVoucher(id: 2, companyId: 1, voucherNo: 'CN-002', date: DateTime(2025, 11, 10), partyName: 'Gupta Textiles', financialYear: '2025-2026', totalAmount: 6000, cgst: 540, sgst: 540, igst: 0, grandTotal: 7080),
  GstVoucher(id: 3, companyId: 1, voucherNo: 'CN-003', date: DateTime(2025, 12, 8), partyName: 'Singh Enterprises', financialYear: '2025-2026', totalAmount: 2500, cgst: 225, sgst: 225, igst: 0, grandTotal: 2950),
];

class CreditNoteScreen extends ConsumerStatefulWidget {
  const CreditNoteScreen({super.key});
  @override
  ConsumerState<CreditNoteScreen> createState() => _CreditNoteScreenState();
}

class _CreditNoteScreenState extends ConsumerState<CreditNoteScreen> {
  String _search = '';

  List<GstVoucher> get _filtered => _demoCreditNotes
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
          title: 'Add Credit Note',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Note No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Credit Note added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Credit Note',
      icon: Icons.note_outlined,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Credit Note',
      body: SasDataCard(
        searchHint: 'Search credit notes...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('NOTE NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('AMOUNT')),
          DataColumn(label: Text('CGST')),
          DataColumn(label: Text('SGST')),
          DataColumn(label: Text('GRAND TOTAL')),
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
            DataCell(Text(_fmtAmt(c.cgst))),
            DataCell(Text(_fmtAmt(c.sgst))),
            DataCell(Text(_fmtAmt(c.grandTotal), style: const TextStyle(fontWeight: FontWeight.bold))),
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
