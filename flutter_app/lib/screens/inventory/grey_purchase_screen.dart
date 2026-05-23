import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/transactions.dart';

final _demoGreyPurchases = [
  InventoryVoucher(id: 1, companyId: 1, voucherNo: 'GP-001', date: DateTime(2025, 10, 5), partyName: 'Grey Mills Pvt Ltd', financialYear: '2025-2026', itemName: 'Cotton Grey 40s', quantity: 500, rate: 120, amount: 60000),
  InventoryVoucher(id: 2, companyId: 1, voucherNo: 'GP-002', date: DateTime(2025, 10, 15), partyName: 'Anand Weavers', financialYear: '2025-2026', itemName: 'Polyester Grey', quantity: 300, rate: 90, amount: 27000),
  InventoryVoucher(id: 3, companyId: 1, voucherNo: 'GP-003', date: DateTime(2025, 11, 2), partyName: 'Surat Textiles', financialYear: '2025-2026', itemName: 'Cotton Grey 60s', quantity: 200, rate: 150, amount: 30000),
  InventoryVoucher(id: 4, companyId: 1, voucherNo: 'GP-004', date: DateTime(2025, 11, 18), partyName: 'Bharat Looms', financialYear: '2025-2026', itemName: 'Silk Grey', quantity: 100, rate: 350, amount: 35000),
];

class GreyPurchaseScreen extends ConsumerStatefulWidget {
  const GreyPurchaseScreen({super.key});
  @override
  ConsumerState<GreyPurchaseScreen> createState() => _GreyPurchaseScreenState();
}

class _GreyPurchaseScreenState extends ConsumerState<GreyPurchaseScreen> {
  String _search = '';

  List<InventoryVoucher> get _filtered => _demoGreyPurchases
      .where((g) => g.voucherNo.toLowerCase().contains(_search.toLowerCase()) || g.partyName.toLowerCase().contains(_search.toLowerCase()) || g.itemName.toLowerCase().contains(_search.toLowerCase()))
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
        final rateCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Grey Purchase',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Voucher No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Item Name', controller: itemCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Quantity', controller: qtyCtrl, keyboardType: TextInputType.number),
            sasTextField(label: 'Rate', controller: rateCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Grey Purchase added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Grey Purchase',
      icon: Icons.warehouse,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Grey Purchase',
      body: SasDataCard(
        searchHint: 'Search grey purchases...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('VOUCHER NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('ITEM')),
          DataColumn(label: Text('QTY')),
          DataColumn(label: Text('RATE')),
          DataColumn(label: Text('AMOUNT')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final g = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(g.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(g.date))),
            DataCell(Text(g.partyName)),
            DataCell(Text(g.itemName)),
            DataCell(Text(g.quantity.toStringAsFixed(0))),
            DataCell(Text(_fmtAmt(g.rate))),
            DataCell(Text(_fmtAmt(g.amount), style: const TextStyle(fontWeight: FontWeight.bold))),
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
