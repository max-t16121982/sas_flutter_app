import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../widgets/sas_widgets.dart';

class Gstr3bScreen extends ConsumerWidget {
  const Gstr3bScreen({super.key});

  String _fmtAmt(double a) => '₹${a.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SasScreenShell(
      title: 'GSTR-3B (Summary Return)',
      icon: Icons.summarize,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _sectionCard('3.1 — Outward Supplies (Tax Liability)', [
              _row('Taxable outward supplies', 250000, 22500, 22500, 0),
              _row('Exempt, nil-rated, non-GST supplies', 15000, 0, 0, 0),
            ]),
            const SizedBox(height: 16),
            _sectionCard('4 — Eligible ITC', [
              _row('ITC Available - Import of goods', 0, 0, 0, 0),
              _row('ITC Available - Inward supplies', 180000, 16200, 16200, 0),
            ]),
            const SizedBox(height: 16),
            _sectionCard('6.1 — Payment of Tax', [
              _taxPaymentRow('CGST', 22500, 16200, 6300),
              _taxPaymentRow('SGST', 22500, 16200, 6300),
              _taxPaymentRow('IGST', 0, 0, 0),
            ]),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1e3c72), Color(0xFF2a5298)]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Tax Payable', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(_fmtAmt(12600), style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(String title, List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72), fontSize: 14)),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _row(String particular, double taxable, double cgst, double sgst, double igst) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(particular, style: const TextStyle(fontSize: 13))),
          Expanded(child: Text(_fmtAmt(taxable), textAlign: TextAlign.right, style: const TextStyle(fontSize: 13))),
          Expanded(child: Text(_fmtAmt(cgst), textAlign: TextAlign.right, style: const TextStyle(fontSize: 13))),
          Expanded(child: Text(_fmtAmt(sgst), textAlign: TextAlign.right, style: const TextStyle(fontSize: 13))),
          Expanded(child: Text(_fmtAmt(igst), textAlign: TextAlign.right, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  Widget _taxPaymentRow(String taxHead, double liability, double itc, double cash) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(taxHead, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
          Expanded(child: Column(children: [const Text('Liability', style: TextStyle(fontSize: 10, color: Colors.grey)), Text(_fmtAmt(liability), style: const TextStyle(fontSize: 13))])),
          Expanded(child: Column(children: [const Text('ITC Used', style: TextStyle(fontSize: 10, color: Colors.grey)), Text(_fmtAmt(itc), style: const TextStyle(fontSize: 13, color: Colors.green))])),
          Expanded(child: Column(children: [const Text('Cash', style: TextStyle(fontSize: 10, color: Colors.grey)), Text(_fmtAmt(cash), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.red))])),
        ],
      ),
    );
  }
}
