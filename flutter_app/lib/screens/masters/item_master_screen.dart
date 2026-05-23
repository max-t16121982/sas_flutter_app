import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class ItemMasterScreen extends ConsumerStatefulWidget {
  const ItemMasterScreen({super.key});
  @override
  ConsumerState<ItemMasterScreen> createState() => _ItemMasterScreenState();
}

class _ItemMasterScreenState extends ConsumerState<ItemMasterScreen> {
  String _search = '';
  final _data = [
    {'name': 'Cotton Grey 40"', 'group': 'Fabrics', 'hsn': '52081300', 'unit': 'MTR', 'rate': 120.0, 'gst': 5.0, 'stock': 500.0},
    {'name': 'Polyester Print 44"', 'group': 'Fabrics', 'hsn': '54077200', 'unit': 'MTR', 'rate': 85.0, 'gst': 5.0, 'stock': 1200.0},
    {'name': 'Silk Dupatta', 'group': 'Garments', 'hsn': '62142090', 'unit': 'PCS', 'rate': 450.0, 'gst': 12.0, 'stock': 250.0},
    {'name': 'Men\'s Shirt', 'group': 'Garments', 'hsn': '62052000', 'unit': 'PCS', 'rate': 650.0, 'gst': 12.0, 'stock': 180.0},
    {'name': 'Thread Roll', 'group': 'Accessories', 'hsn': '52041100', 'unit': 'PCS', 'rate': 35.0, 'gst': 12.0, 'stock': 2000.0},
    {'name': 'Button Pack', 'group': 'Accessories', 'hsn': '96062200', 'unit': 'PKT', 'rate': 25.0, 'gst': 18.0, 'stock': 5000.0},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _data.where((d) => (d['name'] as String).toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'Item Master', icon: Icons.inventory_2,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final nc = TextEditingController(); final hc = TextEditingController(); final rc = TextEditingController();
        return SasFormDialog(title: 'Add Item', formKey: fk, fields: [
          sasTextField(label: 'Item Name', controller: nc, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          sasTextField(label: 'HSN Code', controller: hc),
          sasTextField(label: 'Rate ₹', controller: rc, keyboardType: TextInputType.number),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search items...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')), DataColumn(label: Text('ITEM NAME')), DataColumn(label: Text('GROUP')),
          DataColumn(label: Text('HSN')), DataColumn(label: Text('UNIT')), DataColumn(label: Text('RATE ₹')),
          DataColumn(label: Text('GST %')), DataColumn(label: Text('STOCK')), DataColumn(label: Text('ACTIONS')),
        ],
        rows: filtered.asMap().entries.map((e) {
          final i = e.key; final d = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(d['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(d['group'] as String)),
            DataCell(Text(d['hsn'] as String)),
            DataCell(Text(d['unit'] as String)),
            DataCell(Text('₹${(d['rate'] as double).toStringAsFixed(2)}')),
            DataCell(Text('${d['gst']}%')),
            DataCell(Text('${d['stock']}')),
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
