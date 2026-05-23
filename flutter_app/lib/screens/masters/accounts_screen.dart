import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/masters.dart';

final _demoAccounts = [
  AccountMaster(id: 1, companyId: 1, name: 'Cash', accountGroupId: 14, city: 'Surat', state: 'Gujarat'),
  AccountMaster(id: 2, companyId: 1, name: 'SBI Bank A/c', accountGroupId: 13, city: 'Surat', state: 'Gujarat', phone: '9876543210'),
  AccountMaster(id: 3, companyId: 1, name: 'ABC Traders', accountGroupId: 12, gstNumber: '24AABCU9603R1ZM', city: 'Mumbai', state: 'Maharashtra', phone: '9998887770'),
  AccountMaster(id: 4, companyId: 1, name: 'XYZ Textiles Pvt Ltd', accountGroupId: 11, gstNumber: '24AABCT1234R1ZP', city: 'Ahmedabad', state: 'Gujarat'),
  AccountMaster(id: 5, companyId: 1, name: 'Sales Account', accountGroupId: 10),
  AccountMaster(id: 6, companyId: 1, name: 'Purchase Account', accountGroupId: 9),
  AccountMaster(id: 7, companyId: 1, name: 'Rent Expense', accountGroupId: 7),
  AccountMaster(id: 8, companyId: 1, name: 'Salary Expense', accountGroupId: 7),
  AccountMaster(id: 9, companyId: 1, name: 'CGST Payable', accountGroupId: 15),
  AccountMaster(id: 10, companyId: 1, name: 'SGST Payable', accountGroupId: 15),
];

class AccountsScreen extends ConsumerStatefulWidget {
  const AccountsScreen({super.key});
  @override
  ConsumerState<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends ConsumerState<AccountsScreen> {
  String _search = '';
  List<AccountMaster> get _filtered => _demoAccounts.where((a) =>
      a.name.toLowerCase().contains(_search.toLowerCase()) ||
      (a.gstNumber ?? '').toLowerCase().contains(_search.toLowerCase()) ||
      (a.city ?? '').toLowerCase().contains(_search.toLowerCase())).toList();

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'Accounts (Ledger)',
      icon: Icons.account_balance_wallet,
      onAdd: () => _showForm(),
      addButtonLabel: 'Add Account',
      body: SasDataCard(
        searchHint: 'Search by name, GST, city...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('ACCOUNT NAME')),
          DataColumn(label: Text('GST NUMBER')),
          DataColumn(label: Text('CITY')),
          DataColumn(label: Text('STATE')),
          DataColumn(label: Text('PHONE')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key; final a = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(a.name, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(a.gstNumber ?? '-')),
            DataCell(Text(a.city ?? '-')),
            DataCell(Text(a.state ?? '-')),
            DataCell(Text(a.phone ?? '-')),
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
      final gstCtrl = TextEditingController();
      final cityCtrl = TextEditingController();
      return SasFormDialog(title: 'Add Account', formKey: formKey, fields: [
        sasTextField(label: 'Account Name', controller: nameCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
        sasTextField(label: 'GST Number', controller: gstCtrl),
        sasTextField(label: 'City', controller: cityCtrl),
      ], onSave: () => Navigator.pop(context));
    });
  }
}
