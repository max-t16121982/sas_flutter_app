import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/transactions.dart';

final _demoMillInwards = [
  InventoryVoucher(id: 1, companyId: 1, voucherNo: 'MI-001', date: DateTime(2025, 10, 18), partyName: 'Rajesh Dyeing Mill', financialYear: '2025-2026', itemName: 'Cotton Dyed 40s', quantity: 195, processCharge: 3000),
  InventoryVoucher(id: 2, companyId: 1, voucherNo: 'MI-002', date: DateTime(2025, 11, 1), partyName: 'Sagar Printing Mill', financialYear: '2025-2026', itemName: 'Polyester Printed', quantity: 148, processCharge: 4500),
  InventoryVoucher(id: 3, companyId: 1, voucherNo: 'MI-003', date: DateTime(2025, 11, 15), partyName: 'Anand Processing', financialYear: '2025-2026', itemName: 'Cotton Bleached 60s', quantity: 98, processCharge: 2500),
];

class MillInwardScreen extends ConsumerStatefulWidget {
  const MillInwardScreen({super.key});
  @override
  ConsumerState<MillInwardScreen> createState() => _MillInwardScreenState();
}

class _MillInwardScreenState extends ConsumerState<MillInwardScreen> {
  String _search = '';

  List<InventoryVoucher> get _filtered => _demoMillInwards
      .where((m) => m.voucherNo.toLowerCase().contains(_search.toLowerCase()) || m.partyName.toLowerCase().contains(_search.toLowerCase()) || m.itemName.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final voucherCtrl = TextEditingController();
        final millCtrl = TextEditingController();
        final itemCtrl = TextEditingController();
        final qtyCtrl = TextEditingController();
        final chargeCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Mill Inward',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Voucher No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Mill Name', controller: millCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Item Name', controller: itemCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Quantity', controller: qtyCtrl, keyboardType: TextInputType.number),
            sasTextField(label: 'Process Charge', controller: chargeCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mill Inward added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Mill Inward',
      icon: Icons.input,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Inward',
      body: SasDataCard(
        searchHint: 'Search mill inwards...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('VOUCHER NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('MILL NAME')),
          DataColumn(label: Text('ITEM')),
          DataColumn(label: Text('QUANTITY')),
          DataColumn(label: Text('PROCESS CHARGE')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final m = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(m.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(m.date))),
            DataCell(Text(m.partyName)),
            DataCell(Text(m.itemName)),
            DataCell(Text(m.quantity.toStringAsFixed(0))),
            DataCell(Text(_fmtAmt(m.processCharge))),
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
