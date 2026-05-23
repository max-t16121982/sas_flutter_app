import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class HsnSacScreen extends ConsumerStatefulWidget {
  const HsnSacScreen({super.key});
  @override
  ConsumerState<HsnSacScreen> createState() => _HsnSacScreenState();
}

class _HsnSacScreenState extends ConsumerState<HsnSacScreen> {
  String _search = '';
  final _data = [
    {'code': '52081300', 'desc': 'Woven fabrics of cotton, dyed, plain weave', 'gst': 5.0},
    {'code': '54077200', 'desc': 'Woven fabrics of polyester, dyed', 'gst': 5.0},
    {'code': '62052000', 'desc': 'Men\'s or boys\' shirts of cotton', 'gst': 12.0},
    {'code': '62142090', 'desc': 'Shawls, scarves, mufflers - other', 'gst': 12.0},
    {'code': '52041100', 'desc': 'Cotton sewing thread', 'gst': 12.0},
    {'code': '96062200', 'desc': 'Buttons of base metal', 'gst': 18.0},
    {'code': '9988', 'desc': 'Manufacturing services (SAC)', 'gst': 18.0},
    {'code': '9986', 'desc': 'Support services (SAC)', 'gst': 18.0},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _data.where((d) => (d['code'] as String).contains(_search) || (d['desc'] as String).toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'HSN/SAC Master', icon: Icons.qr_code,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final cc = TextEditingController(); final dc = TextEditingController(); final gc = TextEditingController();
        return SasFormDialog(title: 'Add HSN/SAC Code', formKey: fk, fields: [
          sasTextField(label: 'HSN/SAC Code', controller: cc, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          sasTextField(label: 'Description', controller: dc), sasTextField(label: 'GST Rate %', controller: gc, keyboardType: TextInputType.number),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search by code or description...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [DataColumn(label: Text('SR.NO')), DataColumn(label: Text('HSN/SAC CODE')), DataColumn(label: Text('DESCRIPTION')), DataColumn(label: Text('GST %')), DataColumn(label: Text('ACTIONS'))],
        rows: filtered.asMap().entries.map((e) => DataRow(cells: [
          DataCell(Text('${e.key + 1}'.padLeft(3, '0'))),
          DataCell(Text(e.value['code'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'monospace'))),
          DataCell(SizedBox(width: 300, child: Text(e.value['desc'] as String))),
          DataCell(Text('${e.value['gst']}%')),
          DataCell(Row(children: [IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}), IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {})])),
        ])).toList(),
      ),
    );
  }
}
