import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class _EwayBillRow {
  final String ewbNo;
  final DateTime date;
  final String invoiceNo;
  final String partyName;
  final String fromPlace;
  final String toPlace;
  final double value;
  final String vehicleNo;
  final String status;
  _EwayBillRow({required this.ewbNo, required this.date, required this.invoiceNo, required this.partyName, required this.fromPlace, required this.toPlace, required this.value, required this.vehicleNo, required this.status});
}

final _demoBills = [
  _EwayBillRow(ewbNo: 'EWB-3410001234', date: DateTime(2025, 10, 8), invoiceNo: 'SAL-001', partyName: 'Patel & Sons', fromPlace: 'Surat', toPlace: 'Ahmedabad', value: 76700, vehicleNo: 'GJ-05-AB-1234', status: 'Active'),
  _EwayBillRow(ewbNo: 'EWB-3410005678', date: DateTime(2025, 10, 22), invoiceNo: 'SAL-002', partyName: 'Gupta Textiles', fromPlace: 'Surat', toPlace: 'Mumbai', value: 49560, vehicleNo: 'GJ-05-CD-5678', status: 'Active'),
  _EwayBillRow(ewbNo: 'EWB-3410009012', date: DateTime(2025, 11, 8), invoiceNo: 'SAL-003', partyName: 'Singh Enterprises', fromPlace: 'Surat', toPlace: 'Delhi', value: 103840, vehicleNo: 'GJ-05-EF-9012', status: 'Expired'),
];

class EwayBillScreen extends ConsumerStatefulWidget {
  const EwayBillScreen({super.key});
  @override
  ConsumerState<EwayBillScreen> createState() => _EwayBillScreenState();
}

class _EwayBillScreenState extends ConsumerState<EwayBillScreen> {
  String _search = '';

  List<_EwayBillRow> get _filtered => _demoBills
      .where((b) => b.ewbNo.toLowerCase().contains(_search.toLowerCase()) || b.partyName.toLowerCase().contains(_search.toLowerCase()) || b.invoiceNo.toLowerCase().contains(_search.toLowerCase()))
      .toList();

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return SasScreenShell(
      title: 'E-Way Bill',
      icon: Icons.local_shipping,
      onAdd: () {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Generate E-Way Bill (connects to GST Portal)'), backgroundColor: Color(0xFF1e3c72)));
      },
      addButtonLabel: 'Generate E-Way Bill',
      body: SasDataCard(
        searchHint: 'Search e-way bills...',
        searchText: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        columns: const [
          DataColumn(label: Text('EWB NO')),
          DataColumn(label: Text('DATE')),
          DataColumn(label: Text('INVOICE')),
          DataColumn(label: Text('PARTY')),
          DataColumn(label: Text('FROM')),
          DataColumn(label: Text('TO')),
          DataColumn(label: Text('VALUE')),
          DataColumn(label: Text('VEHICLE')),
          DataColumn(label: Text('STATUS')),
          DataColumn(label: Text('ACTIONS')),
        ],
        rows: _filtered.asMap().entries.map((e) {
          final b = e.value;
          return DataRow(cells: [
            DataCell(Text(b.ewbNo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
            DataCell(Text(_fmtDate(b.date))),
            DataCell(Text(b.invoiceNo)),
            DataCell(Text(b.partyName)),
            DataCell(Text(b.fromPlace)),
            DataCell(Text(b.toPlace)),
            DataCell(Text(_fmtAmt(b.value))),
            DataCell(Text(b.vehicleNo)),
            DataCell(Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: (b.status == 'Active' ? Colors.green : Colors.red).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(b.status, style: TextStyle(color: b.status == 'Active' ? Colors.green[700] : Colors.red[700], fontWeight: FontWeight.bold, fontSize: 11)),
            )),
            DataCell(Row(children: [
              IconButton(icon: const Icon(Icons.visibility, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}, tooltip: 'View'),
              IconButton(icon: const Icon(Icons.print, size: 18, color: Color(0xFF1e3c72)), onPressed: () {}, tooltip: 'Print'),
              IconButton(icon: Icon(Icons.cancel, size: 18, color: Colors.red[400]), onPressed: () {}, tooltip: 'Cancel'),
            ])),
          ]);
        }).toList(),
      ),
    );
  }
}
