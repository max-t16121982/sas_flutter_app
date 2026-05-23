import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/masters.dart';

final _demoGroups = [
  AccountGroup(id: 1, companyId: 1, name: 'Capital Account', type: 'liabilities'),
  AccountGroup(id: 2, companyId: 1, name: 'Current Assets', type: 'assets'),
  AccountGroup(id: 3, companyId: 1, name: 'Current Liabilities', type: 'liabilities'),
  AccountGroup(id: 4, companyId: 1, name: 'Direct Expenses', type: 'expense'),
  AccountGroup(id: 5, companyId: 1, name: 'Direct Income', type: 'income'),
  AccountGroup(id: 6, companyId: 1, name: 'Fixed Assets', type: 'assets'),
  AccountGroup(id: 7, companyId: 1, name: 'Indirect Expenses', type: 'expense'),
  AccountGroup(id: 8, companyId: 1, name: 'Indirect Income', type: 'income'),
  AccountGroup(id: 9, companyId: 1, name: 'Purchase Accounts', type: 'expense'),
  AccountGroup(id: 10, companyId: 1, name: 'Sales Accounts', type: 'income'),
  AccountGroup(id: 11, companyId: 1, name: 'Sundry Creditors', parentId: 3, type: 'liabilities'),
  AccountGroup(id: 12, companyId: 1, name: 'Sundry Debtors', parentId: 2, type: 'assets'),
  AccountGroup(id: 13, companyId: 1, name: 'Bank Accounts', parentId: 2, type: 'assets'),
  AccountGroup(id: 14, companyId: 1, name: 'Cash-in-Hand', parentId: 2, type: 'assets'),
  AccountGroup(id: 15, companyId: 1, name: 'Duties & Taxes', parentId: 3, type: 'liabilities'),
];

class AccountGroupScreen extends ConsumerStatefulWidget {
  const AccountGroupScreen({super.key});
  @override
  ConsumerState<AccountGroupScreen> createState() => _AccountGroupScreenState();
}

class _AccountGroupScreenState extends ConsumerState<AccountGroupScreen> {
  String _search = '';
  List<AccountGroup> get _filtered => _demoGroups.where((g) => g.name.toLowerCase().contains(_search.toLowerCase())).toList();

  Color _typeColor(String type) {
    switch (type) {
      case 'assets': return Colors.blue;
      case 'liabilities': return Colors.orange;
      case 'income': return Colors.green;
      case 'expense': return Colors.red;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'Account Group',
      icon: Icons.account_tree,
      onAdd: () => _showForm(),
      addButtonLabel: 'Add Group',
      body: SasDataCard(
        searchHint: 'Search account groups...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('GROUP NAME')),
          DataColumn(label: Text('TYPE')),
          DataColumn(label: Text('PARENT GROUP')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key; final g = e.value;
          final parentName = g.parentId != null ? _demoGroups.where((p) => p.id == g.parentId).firstOrNull?.name ?? '-' : '-';
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(g.name, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _typeColor(g.type).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
              child: Text(g.type.toUpperCase(), style: TextStyle(color: _typeColor(g.type), fontWeight: FontWeight.bold, fontSize: 11)),
            )),
            DataCell(Text(parentName)),
            DataCell(Row(children: [
              IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
              IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {}),
            ])),
          ]);
        }).toList(),
      ),
    );
  }

  void _showForm() {
    showDialog(context: context, builder: (_) {
      final formKey = GlobalKey<FormState>();
      final nameCtrl = TextEditingController();
      return SasFormDialog(title: 'Add Account Group', formKey: formKey, fields: [
        sasTextField(label: 'Group Name', controller: nameCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
      ], onSave: () => Navigator.pop(context));
    });
  }
}
