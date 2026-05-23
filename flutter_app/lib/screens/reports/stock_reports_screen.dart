import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';
import '../../models/transactions.dart';

final _demoStock = [
  StockSummaryRow(itemName: 'Cotton Grey 40s', unit: 'MTR', openingQty: 200, purchaseQty: 500, salesQty: 350, closingQty: 350, stockValue: 42000),
  StockSummaryRow(itemName: 'Cotton Grey 60s', unit: 'MTR', openingQty: 100, purchaseQty: 200, salesQty: 180, closingQty: 120, stockValue: 18000),
  StockSummaryRow(itemName: 'Polyester Grey', unit: 'MTR', openingQty: 150, purchaseQty: 300, salesQty: 280, closingQty: 170, stockValue: 15300),
  StockSummaryRow(itemName: 'Silk Grey', unit: 'MTR', openingQty: 50, purchaseQty: 100, salesQty: 80, closingQty: 70, stockValue: 24500),
  StockSummaryRow(itemName: 'Cotton Dyed 40s', unit: 'MTR', openingQty: 0, purchaseQty: 195, salesQty: 120, closingQty: 75, stockValue: 13500),
  StockSummaryRow(itemName: 'Polyester Printed', unit: 'MTR', openingQty: 0, purchaseQty: 148, salesQty: 100, closingQty: 48, stockValue: 7200),
  StockSummaryRow(itemName: 'Denim Blue', unit: 'MTR', openingQty: 80, purchaseQty: 250, salesQty: 200, closingQty: 130, stockValue: 26000),
  StockSummaryRow(itemName: 'Linen Natural', unit: 'MTR', openingQty: 60, purchaseQty: 150, salesQty: 120, closingQty: 90, stockValue: 22500),
];

class StockReportsScreen extends ConsumerStatefulWidget {
  const StockReportsScreen({super.key});
  @override
  ConsumerState<StockReportsScreen> createState() => _StockReportsScreenState();
}

class _StockReportsScreenState extends ConsumerState<StockReportsScreen> {
  String _search = '';

  List<StockSummaryRow> get _filtered => _demoStock
      .where((s) => s.itemName.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    final totalValue = _filtered.fold(0.0, (sum, s) => sum + s.stockValue);
    final totalClosing = _filtered.fold(0.0, (sum, s) => sum + s.closingQty);

    return SasScreenShell(
      title: 'Stock Reports',
      icon: Icons.inventory_2,
      actions: [
        IconButton(icon: const Icon(Icons.picture_as_pdf, color: Colors.white), onPressed: () {}, tooltip: 'Export PDF'),
        IconButton(icon: const Icon(Icons.table_chart, color: Colors.white), onPressed: () {}, tooltip: 'Export Excel'),
      ],
      body: Column(
        children: [
          // Summary Cards
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Items', style: TextStyle(fontSize: 11, color: Colors.blue, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text('${_filtered.length}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Closing Qty', style: TextStyle(fontSize: 11, color: Colors.green, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(totalClosing.toStringAsFixed(0), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Total Stock Value', style: TextStyle(fontSize: 11, color: Colors.orange, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(_fmtAmt(totalValue), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Table
          Expanded(
            child: SasDataCard(
              searchHint: 'Search items...',
              searchText: _search,
              onSearchChanged: (v) => setState(() => _search = v),
              columns: const [
                DataColumn(label: Text('ITEM NAME')),
                DataColumn(label: Text('UNIT')),
                DataColumn(label: Text('OPENING')),
                DataColumn(label: Text('PURCHASE')),
                DataColumn(label: Text('SALES')),
                DataColumn(label: Text('CLOSING')),
                DataColumn(label: Text('VALUE (₹)')),
              ],
              rows: _filtered.map((s) => DataRow(cells: [
                DataCell(Text(s.itemName, style: const TextStyle(fontWeight: FontWeight.w500))),
                DataCell(Text(s.unit)),
                DataCell(Text(s.openingQty.toStringAsFixed(0))),
                DataCell(Text(s.purchaseQty.toStringAsFixed(0), style: const TextStyle(color: Colors.green))),
                DataCell(Text(s.salesQty.toStringAsFixed(0), style: const TextStyle(color: Colors.blue))),
                DataCell(Text(s.closingQty.toStringAsFixed(0), style: const TextStyle(fontWeight: FontWeight.bold))),
                DataCell(Text(_fmtAmt(s.stockValue), style: const TextStyle(fontWeight: FontWeight.bold))),
              ])).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
