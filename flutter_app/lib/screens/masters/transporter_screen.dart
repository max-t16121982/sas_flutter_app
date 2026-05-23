import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class TransporterScreen extends ConsumerStatefulWidget {
  const TransporterScreen({super.key});
  @override
  ConsumerState<TransporterScreen> createState() => _TransporterScreenState();
}

class _TransporterScreenState extends ConsumerState<TransporterScreen> {
  String _search = '';
  final _data = [
    {'name': 'Shree Transport Co.', 'gst': '24AABCS1234R1ZP', 'vehicle': 'GJ-05-AB-1234', 'contact': '9876543210'},
    {'name': 'Raj Logistics', 'gst': '24AABCR5678R1ZQ', 'vehicle': 'GJ-06-CD-5678', 'contact': '9988776655'},
    {'name': 'Fast Cargo Pvt Ltd', 'gst': '27AABCF9012R1ZR', 'vehicle': 'MH-04-EF-9012', 'contact': '9112233445'},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _data.where((d) => (d['name']!).toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'Transporter Master', icon: Icons.local_shipping,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final nc = TextEditingController(); final gc = TextEditingController(); final vc = TextEditingController();
        return SasFormDialog(title: 'Add Transporter', formKey: fk, fields: [
          sasTextField(label: 'Transporter Name', controller: nc, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          sasTextField(label: 'GST Number', controller: gc), sasTextField(label: 'Vehicle No', controller: vc),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search transporters...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [DataColumn(label: Text('SR.NO')), DataColumn(label: Text('NAME')), DataColumn(label: Text('GST NO')), DataColumn(label: Text('VEHICLE')), DataColumn(label: Text('CONTACT')), DataColumn(label: Text('ACTIONS'))],
        rows: filtered.asMap().entries.map((e) => DataRow(cells: [
          DataCell(Text('${e.key + 1}'.padLeft(3, '0'))), DataCell(Text(e.value['name']!, style: const TextStyle(fontWeight: FontWeight.bold))),
          DataCell(Text(e.value['gst']!)), DataCell(Text(e.value['vehicle']!)), DataCell(Text(e.value['contact']!)),
          DataCell(Row(children: [IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}), IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {})])),
        ])).toList(),
      ),
    );
  }
}
