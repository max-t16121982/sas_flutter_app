import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class OpeningBalanceScreen extends ConsumerStatefulWidget {
  const OpeningBalanceScreen({super.key});
  @override
  ConsumerState<OpeningBalanceScreen> createState() => _OpeningBalanceScreenState();
}

class _OpeningBalanceScreenState extends ConsumerState<OpeningBalanceScreen> {
  String _search = '';
  final _demoData = [
    {'account': 'Cash', 'debit': 50000.0, 'credit': 0.0},
    {'account': 'SBI Bank A/c', 'debit': 250000.0, 'credit': 0.0},
    {'account': 'ABC Traders', 'debit': 75000.0, 'credit': 0.0},
    {'account': 'XYZ Textiles Pvt Ltd', 'debit': 0.0, 'credit': 120000.0},
    {'account': 'Capital Account', 'debit': 0.0, 'credit': 500000.0},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _demoData.where((d) => (d['account'] as String).toLowerCase().contains(_search.toLowerCase())).toList();
    return SasScreenShell(
      title: 'Opening Balance',
      icon: Icons.account_balance,
      onAdd: () => showDialog(context: context, builder: (_) {
        final fk = GlobalKey<FormState>(); final ac = TextEditingController(); final dc = TextEditingController(); final cc = TextEditingController();
        return SasFormDialog(title: 'Add Opening Balance', formKey: fk, fields: [
          sasTextField(label: 'Account', controller: ac, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
          sasTextField(label: 'Debit ₹', controller: dc, keyboardType: TextInputType.number),
          sasTextField(label: 'Credit ₹', controller: cc, keyboardType: TextInputType.number),
        ], onSave: () => Navigator.pop(context));
      }),
      body: SasDataCard(
        searchHint: 'Search accounts...', searchText: _search, onSearchChanged: (v) => setState(() => _search = v),
        columns: const [DataColumn(label: Text('SR.NO')), DataColumn(label: Text('ACCOUNT')), DataColumn(label: Text('DEBIT ₹')), DataColumn(label: Text('CREDIT ₹')), DataColumn(label: Text('ACTIONS'))],
        rows: filtered.asMap().entries.map((e) {
          final i = e.key; final d = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(d['account'] as String, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text('₹${(d['debit'] as double).toStringAsFixed(2)}')),
            DataCell(Text('₹${(d['credit'] as double).toStringAsFixed(2)}')),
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
