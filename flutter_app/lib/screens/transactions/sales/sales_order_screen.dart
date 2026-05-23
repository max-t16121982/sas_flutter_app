import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

final _demoSalesOrders = [
  OrderVoucher(id: 1, companyId: 1, voucherNo: 'SO-001', date: DateTime(2025, 10, 3), partyName: 'Patel & Sons', financialYear: '2025-2026', totalAmount: 65000, cgst: 5850, sgst: 5850, igst: 0, grandTotal: 76700, status: 'pending', items: []),
  OrderVoucher(id: 2, companyId: 1, voucherNo: 'SO-002', date: DateTime(2025, 10, 15), partyName: 'Gupta Textiles', financialYear: '2025-2026', totalAmount: 42000, cgst: 3780, sgst: 3780, igst: 0, grandTotal: 49560, status: 'approved', items: []),
  OrderVoucher(id: 3, companyId: 1, voucherNo: 'SO-003', date: DateTime(2025, 11, 2), partyName: 'Singh Enterprises', financialYear: '2025-2026', totalAmount: 88000, cgst: 7920, sgst: 7920, igst: 0, grandTotal: 103840, status: 'completed', items: []),
  OrderVoucher(id: 4, companyId: 1, voucherNo: 'SO-004', date: DateTime(2025, 11, 20), partyName: 'Kumar Trading Co', financialYear: '2025-2026', totalAmount: 35000, cgst: 3150, sgst: 3150, igst: 0, grandTotal: 41300, status: 'pending', items: []),
];

class SalesOrderScreen extends ConsumerStatefulWidget {
  const SalesOrderScreen({super.key});
  @override
  ConsumerState<SalesOrderScreen> createState() => _SalesOrderScreenState();
}

class _SalesOrderScreenState extends ConsumerState<SalesOrderScreen> {
  String _search = '';

  List<OrderVoucher> get _filtered => _demoSalesOrders
      .where((o) => o.voucherNo.toLowerCase().contains(_search.toLowerCase()) || o.partyName.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  Color _statusColor(String status) {
    switch (status) {
      case 'approved': return Colors.blue;
      case 'completed': return Colors.green;
      case 'cancelled': return Colors.red;
      default: return Colors.orange;
    }
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (_) {
        final formKey = GlobalKey<FormState>();
        final voucherCtrl = TextEditingController();
        final partyCtrl = TextEditingController();
        final amountCtrl = TextEditingController();
        return SasFormDialog(
          title: 'Add Sales Order',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Order No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Total Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sales Order added (demo)'), backgroundColor: Color(0xFF1e3c72)));
            }
          },
        );
      },
    );
  }

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'Sales Order',
      icon: Icons.list_alt,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Order',
      body: SasDataCard(
        searchHint: 'Search sales orders...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('ORDER NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('PARTY NAME')),
          DataColumn(label: Text('TOTAL')),
          DataColumn(label: Text('STATUS')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final i = e.key;
          final o = e.value;
          return DataRow(cells: [
            DataCell(Text('${i + 1}'.padLeft(3, '0'))),
            DataCell(Text(o.voucherNo, style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(Text(_fmtDate(o.date))),
            DataCell(Text(o.partyName)),
            DataCell(Text(_fmtAmt(o.grandTotal))),
            DataCell(Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _statusColor(o.status).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
              child: Text(o.status.toUpperCase(), style: TextStyle(color: _statusColor(o.status), fontWeight: FontWeight.bold, fontSize: 11)),
            )),
            DataCell(Row(children: [
              IconButton(icon: const Icon(Icons.visibility, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
              IconButton(icon: const Icon(Icons.edit, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}),
              IconButton(icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), onPressed: () {}),
            ])),
          ]);
        }).toList(),
      ),
    );
  }
}
