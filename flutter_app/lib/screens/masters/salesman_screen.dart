import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/masters.dart';

// Demo data for Salesman Master
final _demoSalesmen = [
  SalesmanMasterModel(id: 1, companyId: 1, name: 'Rajesh Kumar', phone: '9876543210', commission: 2.5, area: 'North Zone'),
  SalesmanMasterModel(id: 2, companyId: 1, name: 'Amit Patel', phone: '9876543211', commission: 3.0, area: 'West Zone'),
  SalesmanMasterModel(id: 3, companyId: 1, name: 'Suresh Singh', phone: '9876543212', commission: 2.0, area: 'South Zone'),
  SalesmanMasterModel(id: 4, companyId: 1, name: 'Vikram Sharma', phone: '9876543213', commission: 2.75, area: 'East Zone'),
  SalesmanMasterModel(id: 5, companyId: 1, name: 'Priya Mehta', phone: '9876543214', commission: 3.5, area: 'Central Zone'),
];

class SalesmanScreen extends ConsumerStatefulWidget {
  const SalesmanScreen({super.key});
  @override
  ConsumerState<SalesmanScreen> createState() => _SalesmanScreenState();
}

class _SalesmanScreenState extends ConsumerState<SalesmanScreen> {
  String _search = '';

  List<SalesmanMasterModel> get _filtered => _demoSalesmen
      .where((s) =>
          s.name.toLowerCase().contains(_search.toLowerCase()) ||
          (s.area ?? '').toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final nameCtrl = TextEditingController();
        final phoneCtrl = TextEditingController();
        final commissionCtrl = TextEditingController();
        final areaCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Salesman',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Name', controller: nameCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Phone', controller: phoneCtrl, keyboardType: TextInputType.phone),
            sasTextField(label: 'Commission %', controller: commissionCtrl, keyboardType: TextInputType.number),
            sasTextField(label: 'Area', controller: areaCtrl),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Salesman added (demo)'), backgroundColor: Color(0xFF1e3c72)),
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
      title: 'Salesman Master',
      icon: Icons.person_pin,
      onAdd: _showAddDialog,
      addButtonLabel: 'Add Salesman',
      body: SasDataCard(
        searchHint: 'Search salesmen...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('NAME')),
          DataColumn(label: Text('PHONE')),
          DataColumn(label: Text('COMMISSION %')),
          DataColumn(label: Text('AREA')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final s = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(s.phone ?? '-')),
            DataCell(Text('${s.commission}%')),
            DataCell(Text(s.area ?? '-')),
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
