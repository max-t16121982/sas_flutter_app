import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class ItemSubGroupScreen extends ConsumerStatefulWidget {
  const ItemSubGroupScreen({super.key});
  @override
  ConsumerState<ItemSubGroupScreen> createState() => _ItemSubGroupScreenState();
}

class _ItemSubGroupScreenState extends ConsumerState<ItemSubGroupScreen> {
  String _search = '';
  final _data = [
    {'name': 'Cotton Fabric', 'group': 'Fabrics'},
    {'name': 'Silk Fabric', 'group': 'Fabrics'},
    {'name': 'Polyester Fabric', 'group': 'Fabrics'},
    {'name': 'Men\'s Wear', 'group': 'Garments'},
    {'name': 'Women\'s Wear', 'group': 'Garments'},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _data.where((d) => (d['name']!).toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'Item Sub Group', icon: Icons.subdirectory_arrow_right,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final nc = TextEditingController();
        return SasFormDialog(title: 'Add Item Sub Group', formKey: fk, fields: [
          sasTextField(label: 'Sub Group Name', controller: nc, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search sub groups...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [DataColumn(label: Text('SR.NO')), DataColumn(label: Text('SUB GROUP')), DataColumn(label: Text('PARENT GROUP')), DataColumn(label: Text('ACTIONS'))],
        rows: filtered.asMap().entries.map((e) => DataRow(cells: [
          DataCell(Text('${e.key + 1}'.padLeft(3, '0'))),
          DataCell(Text(e.value['name']!, style: const TextStyle(fontWeight: FontWeight.bold))),
          DataCell(Text(e.value['group']!)),
          DataCell(Row(children: [
            IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
            IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {}),
          ])),
        ])).toList(),
      ),
    );
  }
}
