import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class ItemGroupScreen extends ConsumerStatefulWidget {
  const ItemGroupScreen({super.key});
  @override
  ConsumerState<ItemGroupScreen> createState() => _ItemGroupScreenState();
}

class _ItemGroupScreenState extends ConsumerState<ItemGroupScreen> {
  String _search = '';
  final _data = ['Fabrics', 'Garments', 'Accessories', 'Raw Materials', 'Finished Goods'];

  @override
  Widget build(BuildContext context) {
    final filtered = _data.where((d) => d.toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'Item Group', icon: Icons.category,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final nc = TextEditingController();
        return SasFormDialog(title: 'Add Item Group', formKey: fk, fields: [
          sasTextField(label: 'Group Name', controller: nc, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search item groups...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [DataColumn(label: Text('SR.NO')), DataColumn(label: Text('GROUP NAME')), DataColumn(label: Text('ACTIONS'))],
        rows: filtered.asMap().entries.map((e) => DataRow(cells: [
          DataCell(Text('${e.key + 1}'.padLeft(3, '0'))),
          DataCell(Text(e.value, style: const TextStyle(fontWeight: FontWeight.bold))),
          DataCell(Row(children: [
            IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
            IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {}),
          ])),
        ])).toList(),
      ),
    );
  }
}
