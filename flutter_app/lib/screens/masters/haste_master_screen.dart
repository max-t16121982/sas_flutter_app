import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/masters.dart';

// Demo data for Haste Master
final _demoHastes = [
  HasteMasterModel(id: 1, companyId: 1, name: 'Cotton Grey', details: 'Raw cotton grey fabric'),
  HasteMasterModel(id: 2, companyId: 1, name: 'Polyester Mix', details: 'Polyester blend fabric'),
  HasteMasterModel(id: 3, companyId: 1, name: 'Silk Raw', details: 'Raw silk material'),
  HasteMasterModel(id: 4, companyId: 1, name: 'Denim Blue', details: 'Blue denim fabric'),
  HasteMasterModel(id: 5, companyId: 1, name: 'Linen Natural', details: 'Natural linen cloth'),
];

class HasteMasterScreen extends ConsumerStatefulWidget {
  const HasteMasterScreen({super.key});
  @override
  ConsumerState<HasteMasterScreen> createState() => _HasteMasterScreenState();
}

class _HasteMasterScreenState extends ConsumerState<HasteMasterScreen> {
  String _search = '';

  List<HasteMasterModel> get _filtered => _demoHastes
      .where((h) =>
          h.name.toLowerCase().contains(_search.toLowerCase()) ||
          (h.details ?? '').toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final nameCtrl = TextEditingController();
        final detailsCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Haste',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Name', controller: nameCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Details', controller: detailsCtrl, maxLines: 2),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Haste added (demo)'), backgroundColor: Color(0xFF1e3c72)),
              );
            }
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'Haste Master',
      icon: Icons.category,
      onAdd: _showAddDialog,
      addButtonLabel: 'Add Haste',
      body: SasDataCard(
        searchHint: 'Search hastes...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('NAME')),
          DataColumn(label: Text('DETAILS')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final h = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(h.name, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(h.details ?? '-')),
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
