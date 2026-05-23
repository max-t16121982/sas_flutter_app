import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class CityMasterScreen extends ConsumerStatefulWidget {
  const CityMasterScreen({super.key});
  @override
  ConsumerState<CityMasterScreen> createState() => _CityMasterScreenState();
}

class _CityMasterScreenState extends ConsumerState<CityMasterScreen> {
  String _search = '';
  final _data = [
    {'name': 'Surat', 'state': 'Gujarat', 'pin': '395001'}, {'name': 'Mumbai', 'state': 'Maharashtra', 'pin': '400001'},
    {'name': 'Ahmedabad', 'state': 'Gujarat', 'pin': '380001'}, {'name': 'Delhi', 'state': 'Delhi', 'pin': '110001'},
    {'name': 'Jaipur', 'state': 'Rajasthan', 'pin': '302001'}, {'name': 'Bengaluru', 'state': 'Karnataka', 'pin': '560001'},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _data.where((d) => (d['name']!).toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'City Master', icon: Icons.location_city,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final nc = TextEditingController(); final sc = TextEditingController(); final pc = TextEditingController();
        return SasFormDialog(title: 'Add City', formKey: fk, fields: [
          sasTextField(label: 'City Name', controller: nc, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          sasTextField(label: 'State', controller: sc), sasTextField(label: 'Pin Code', controller: pc, keyboardType: TextInputType.number),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search cities...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [DataColumn(label: Text('SR.NO')), DataColumn(label: Text('CITY')), DataColumn(label: Text('STATE')), DataColumn(label: Text('PIN CODE')), DataColumn(label: Text('ACTIONS'))],
        rows: filtered.asMap().entries.map((e) => DataRow(cells: [
          DataCell(Text('${e.key + 1}'.padLeft(3, '0'))), DataCell(Text(e.value['name']!, style: const TextStyle(fontWeight: FontWeight.bold))),
          DataCell(Text(e.value['state']!)), DataCell(Text(e.value['pin']!)),
          DataCell(Row(children: [IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}), IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {})])),
        ])).toList(),
      ),
    );
  }
}
