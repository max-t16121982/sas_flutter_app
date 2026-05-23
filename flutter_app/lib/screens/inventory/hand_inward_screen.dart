import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/transactions.dart';

final _demoHandInwards = [
  InventoryVoucher(id: 1, companyId: 1, voucherNo: 'HI-001', date: DateTime(2025, 10, 20), partyName: 'Ramesh Hand Work', financialYear: '2025-2026', itemName: 'Cotton Embroidered 40s', quantity: 48, processCharge: 2400),
  InventoryVoucher(id: 2, companyId: 1, voucherNo: 'HI-002', date: DateTime(2025, 11, 5), partyName: 'Suresh Embroidery', financialYear: '2025-2026', itemName: 'Polyester Embroidered', quantity: 28, processCharge: 1680),
  InventoryVoucher(id: 3, companyId: 1, voucherNo: 'HI-003', date: DateTime(2025, 11, 18), partyName: 'Kiran Stitching', financialYear: '2025-2026', itemName: 'Silk Stitched', quantity: 24, processCharge: 3600),
];

class HandInwardScreen extends ConsumerStatefulWidget {
  const HandInwardScreen({super.key});
  @override
  ConsumerState<HandInwardScreen> createState() => _HandInwardScreenState();
}

class _HandInwardScreenState extends ConsumerState<HandInwardScreen> {
  String _search = '';

  List<InventoryVoucher> get _filtered => _demoHandInwards
      .where((h) => h.voucherNo.toLowerCase().contains(_search.toLowerCase()) || h.partyName.toLowerCase().contains(_search.toLowerCase()) || h.itemName.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final voucherCtrl = TextEditingController();
        final partyCtrl = TextEditingController();
        final itemCtrl = TextEditingController();
        final qtyCtrl = TextEditingController();
        final chargeCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Hand Inward',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Voucher No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Item Name', controller: itemCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Quantity', controller: qtyCtrl, keyboardType: TextInputType.number),
            sasTextField(label: 'Process Charge', controller: chargeCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Hand Inward added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Hand Inward',
      icon: Icons.move_to_inbox,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Inward',
      body: SasDataCard(
        searchHint: 'Search hand inwards...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('VOUCHER NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('ITEM')),
          DataColumn(label: Text('QUANTITY')),
          DataColumn(label: Text('PROCESS CHARGE')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final h = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(h.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(h.date))),
            DataCell(Text(h.partyName)),
            DataCell(Text(h.itemName)),
            DataCell(Text(h.quantity.toStringAsFixed(0))),
            DataCell(Text(_fmtAmt(h.processCharge))),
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
