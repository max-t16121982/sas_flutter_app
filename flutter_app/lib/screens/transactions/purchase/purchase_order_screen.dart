import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/sas_widgets.dart';
import '../../../models/transactions.dart';

// Demo data
final _demoOrders = [
  OrderVoucher(id: 1, companyId: 1, voucherNo: 'PO-001', date: DateTime(2025, 10, 5), partyName: 'ABC Textiles', financialYear: '2025-2026', totalAmount: 50000, cgst: 4500, sgst: 4500, igst: 0, grandTotal: 59000, status: 'pending', items: []),
  OrderVoucher(id: 2, companyId: 1, voucherNo: 'PO-002', date: DateTime(2025, 10, 12), partyName: 'XYZ Fabrics', financialYear: '2025-2026', totalAmount: 75000, cgst: 6750, sgst: 6750, igst: 0, grandTotal: 88500, status: 'approved', items: []),
  OrderVoucher(id: 3, companyId: 1, voucherNo: 'PO-003', date: DateTime(2025, 11, 1), partyName: 'Mehta Traders', financialYear: '2025-2026', totalAmount: 32000, cgst: 2880, sgst: 2880, igst: 0, grandTotal: 37760, status: 'completed', items: []),
  OrderVoucher(id: 4, companyId: 1, voucherNo: 'PO-004', date: DateTime(2025, 11, 15), partyName: 'Sharma Cloth House', financialYear: '2025-2026', totalAmount: 45000, cgst: 4050, sgst: 4050, igst: 0, grandTotal: 53100, status: 'pending', items: []),
];

class PurchaseOrderScreen extends ConsumerStatefulWidget {
  const PurchaseOrderScreen({super.key});
  @override
  ConsumerState<PurchaseOrderScreen> createState() => _PurchaseOrderScreenState();
}

class _PurchaseOrderScreenState extends ConsumerState<PurchaseOrderScreen> {
  String _search = '';

  List<OrderVoucher> get _filtered => _demoOrders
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
          title: 'Add Purchase Order',
          formKey: formKey,
          fields: [
            sasTextField(label: 'Voucher No', controller: voucherCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Party Name', controller: partyCtrl, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
            sasTextField(label: 'Total Amount', controller: amountCtrl, keyboardType: TextInputType.number),
          ],
          onSave: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Purchase Order added (demo)'), backgroundColor: Color(0xFF1e3c72)));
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
      title: 'Purchase Order',
      icon: Icons.shopping_cart_checkout,
      onAdd: _showAddDialog,
      addButtonLabel: 'New Order',
      body: SasDataCard(
        searchHint: 'Search orders...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('SR.NO')),
          DataColumn(label: Text('VOUCHER NO')),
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
