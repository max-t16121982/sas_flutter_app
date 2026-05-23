import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/masters.dart';

// Demo data for Session Master
final _demoSessions = [
  SessionMaster(id: 1, companyId: 1, financialYear: '2024-2025', startDate: DateTime(2024, 4, 1), endDate: DateTime(2025, 3, 31), isActive: false),
  SessionMaster(id: 2, companyId: 1, financialYear: '2025-2026', startDate: DateTime(2025, 4, 1), endDate: DateTime(2026, 3, 31), isActive: true),
  SessionMaster(id: 3, companyId: 1, financialYear: '2026-2027', startDate: DateTime(2026, 4, 1), endDate: DateTime(2027, 3, 31), isActive: false),
];

class SessionMasterScreen extends ConsumerStatefulWidget {
  const SessionMasterScreen({super.key});
  @override
  ConsumerState<SessionMasterScreen> createState() => _SessionMasterScreenState();
}

class _SessionMasterScreenState extends ConsumerState<SessionMasterScreen> {
  String _search = '';

  List<SessionMaster> get _filtered => _demoSessions
      .where((s) => s.financialYear.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final yearCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Session',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Financial Year (e.g. 2025-2026)', controller: yearCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          ],
          onSave: () { Navigator.pop(context); setState(() {}); },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'Session Master',
      icon: Icons.date_range,
      onAdd: _showAddDialog,
      addButtonLabel: 'Add Session',
      body: SasDataCard(
        searchHint: 'Search sessions...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('FINANCIAL YEAR')),
          DataColumn(label: Text('START DATE')),
          DataColumn(label: Text('END DATE')),
          DataColumn(label: Text('STATUS')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final s = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(s.financialYear, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text('${s.startDate.day}/${s.startDate.month}/${s.startDate.year}')),
            DataCell(Text('${s.endDate.day}/${s.endDate.month}/${s.endDate.year}')),
            DataCell(Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: s.isActive ? Colors.green.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(s.isActive ? 'Active' : 'Inactive',
                  style: TextStyle(color: s.isActive ? Colors.green[700] : Colors.grey[600], fontWeight: FontWeight.bold, fontSize: 12)),
            )),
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
