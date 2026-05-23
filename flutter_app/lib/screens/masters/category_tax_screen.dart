import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class CategoryTaxScreen extends ConsumerStatefulWidget {
  const CategoryTaxScreen({super.key});
  @override
  ConsumerState<CategoryTaxScreen> createState() => _CategoryTaxScreenState();
}

class _CategoryTaxScreenState extends ConsumerState<CategoryTaxScreen> {
  String _search = '';
  final _data = [
    {'name': 'GST 5%', 'cgst': 2.5, 'sgst': 2.5, 'igst': 5.0},
    {'name': 'GST 12%', 'cgst': 6.0, 'sgst': 6.0, 'igst': 12.0},
    {'name': 'GST 18%', 'cgst': 9.0, 'sgst': 9.0, 'igst': 18.0},
    {'name': 'GST 28%', 'cgst': 14.0, 'sgst': 14.0, 'igst': 28.0},
    {'name': 'Exempt', 'cgst': 0.0, 'sgst': 0.0, 'igst': 0.0},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _data.where((d) => (d['name'] as String).toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'Category Tax Master', icon: Icons.percent,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final nc = TextEditingController(); final cc = TextEditingController(); final sc = TextEditingController();
        return SasFormDialog(title: 'Add Tax Category', formKey: fk, fields: [
          sasTextField(label: 'Category Name', controller: nc, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          sasTextField(label: 'CGST %', controller: cc, keyboardType: TextInputType.number),
          sasTextField(label: 'SGST %', controller: sc, keyboardType: TextInputType.number),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search tax categories...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [DataColumn(label: Text('SR.NO')), DataColumn(label: Text('CATEGORY')), DataColumn(label: Text('CGST %')), DataColumn(label: Text('SGST %')), DataColumn(label: Text('IGST %')), DataColumn(label: Text('ACTIONS'))],
        rows: filtered.asMap().entries.map((e) => DataRow(cells: [
          DataCell(Text('${e.key + 1}'.padLeft(3, '0'))),
          DataCell(Text(e.value['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold))),
          DataCell(Text('${e.value['cgst']}%')), DataCell(Text('${e.value['sgst']}%')), DataCell(Text('${e.value['igst']}%')),
          DataCell(Row(children: [IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}), IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {})])),
        ])).toList(),
      ),
    );
  }
}
