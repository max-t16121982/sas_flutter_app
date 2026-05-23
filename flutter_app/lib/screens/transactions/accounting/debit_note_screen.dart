import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoDebitNotes = [
  GstVoucher(id: 1, companyId: 1, voucherNo: 'DN-001', date: DateTime(2025, 10, 12), partyName: 'ABC Textiles', financialYear: '2025-2026', totalAmount: 5000, cgst: 450, sgst: 450, igst: 0, grandTotal: 5900),
  GstVoucher(id: 2, companyId: 1, voucherNo: 'DN-002', date: DateTime(2025, 11, 8), partyName: 'XYZ Fabrics', financialYear: '2025-2026', totalAmount: 3000, cgst: 270, sgst: 270, igst: 0, grandTotal: 3540),
  GstVoucher(id: 3, companyId: 1, voucherNo: 'DN-003', date: DateTime(2025, 12, 5), partyName: 'Mehta Traders', financialYear: '2025-2026', totalAmount: 7500, cgst: 675, sgst: 675, igst: 0, grandTotal: 8850),
];

class DebitNoteScreen extends ConsumerStatefulWidget {
  const DebitNoteScreen({super.key});
  @override
  ConsumerState<DebitNoteScreen> createState() => _DebitNoteScreenState();
}

class _DebitNoteScreenState extends ConsumerState<DebitNoteScreen> {
  String _search = '';

  List<GstVoucher> get _filtered => _demoDebitNotes
      .where((d) => d.voucherNo.toLowerCase().contains(_search.toLowerCase()) || d.partyName.toLowerCase().contains(_search.toLowerCase()))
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
          title: 'Add Debit Note',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Note No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Debit Note added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Debit Note',
      icon: Icons.note_add,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Debit Note',
      body: SasDataCard(
        searchHint: 'Search debit notes...',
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
          final d = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(d.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(d.date))),
            DataCell(Text(d.partyName)),
            DataCell(Text(_fmtAmt(d.totalAmount))),
            DataCell(Text(_fmtAmt(d.cgst))),
            DataCell(Text(_fmtAmt(d.sgst))),
            DataCell(Text(_fmtAmt(d.grandTotal), style: const TextStyle(fontWeight: FontWeight.bold))),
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
