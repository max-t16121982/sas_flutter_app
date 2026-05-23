// ─────────────────────────── TRANSACTION MODELS ───────────────────────────

/// Generic voucher line item used across purchase/sales
class VoucherItem {
  final int id;
  final String itemName;
  final String? hsnCode;
  final double quantity;
  final double rate;
  final double amount;
  final double gstRate;

  VoucherItem({
    required this.id,
    required this.itemName,
    this.hsnCode,
    required this.quantity,
    required this.rate,
    required this.amount,
    this.gstRate = 0,
  });

  factory VoucherItem.fromJson(Map<String, dynamic> json) => VoucherItem(
        id: json['id'],
        itemName: json['itemName'],
        hsnCode: json['hsnCode'],
        quantity: double.parse(json['quantity'].toString()),
        rate: double.parse(json['rate'].toString()),
        amount: double.parse(json['amount'].toString()),
        gstRate: double.parse((json['gstRate'] ?? 0).toString()),
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'itemName': itemName, 'hsnCode': hsnCode,
        'quantity': quantity, 'rate': rate, 'amount': amount, 'gstRate': gstRate,
      };
}

/// Base voucher with GST fields used by Purchase, Sale, PurchaseReturn, SaleReturn
class GstVoucher {
  final int id;
  final int companyId;
  final String voucherNo;
  final DateTime date;
  final String partyName;
  final String financialYear;
  final double totalAmount;
  final double cgst;
  final double sgst;
  final double igst;
  final double grandTotal;
  final String? narration;
  final List<VoucherItem> items;

  GstVoucher({
    required this.id,
    required this.companyId,
    required this.voucherNo,
    required this.date,
    required this.partyName,
    required this.financialYear,
    required this.totalAmount,
    this.cgst = 0,
    this.sgst = 0,
    this.igst = 0,
    required this.grandTotal,
    this.narration,
    this.items = const [],
  });

  factory GstVoucher.fromJson(Map<String, dynamic> json) => GstVoucher(
        id: json['id'],
        companyId: json['companyId'],
        voucherNo: json['voucherNo'],
        date: DateTime.parse(json['date']),
        partyName: json['partyName'],
        financialYear: json['financialYear'],
        totalAmount: double.parse(json['totalAmount'].toString()),
        cgst: double.parse((json['cgst'] ?? 0).toString()),
        sgst: double.parse((json['sgst'] ?? 0).toString()),
        igst: double.parse((json['igst'] ?? 0).toString()),
        grandTotal: double.parse(json['grandTotal'].toString()),
        narration: json['narration'],
        items: (json['items'] as List?)?.map((e) => VoucherItem.fromJson(e)).toList() ?? [],
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'companyId': companyId, 'voucherNo': voucherNo,
        'date': date.toIso8601String(), 'partyName': partyName,
        'financialYear': financialYear, 'totalAmount': totalAmount,
        'cgst': cgst, 'sgst': sgst, 'igst': igst, 'grandTotal': grandTotal,
        'narration': narration,
        'items': items.map((e) => e.toJson()).toList(),
      };
}

/// Simple voucher without GST (Challan)
class SimpleVoucher {
  final int id;
  final int companyId;
  final String voucherNo;
  final DateTime date;
  final String partyName;
  final String financialYear;
  final double totalAmount;
  final String? narration;
  final List<VoucherItem> items;

  SimpleVoucher({
    required this.id,
    required this.companyId,
    required this.voucherNo,
    required this.date,
    required this.partyName,
    required this.financialYear,
    required this.totalAmount,
    this.narration,
    this.items = const [],
  });

  factory SimpleVoucher.fromJson(Map<String, dynamic> json) => SimpleVoucher(
        id: json['id'],
        companyId: json['companyId'],
        voucherNo: json['voucherNo'],
        date: DateTime.parse(json['date']),
        partyName: json['partyName'],
        financialYear: json['financialYear'],
        totalAmount: double.parse(json['totalAmount'].toString()),
        narration: json['narration'],
        items: (json['items'] as List?)?.map((e) => VoucherItem.fromJson(e)).toList() ?? [],
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'companyId': companyId, 'voucherNo': voucherNo,
        'date': date.toIso8601String(), 'partyName': partyName,
        'financialYear': financialYear, 'totalAmount': totalAmount,
        'narration': narration,
        'items': items.map((e) => e.toJson()).toList(),
      };
}

/// Order voucher (with status field)
class OrderVoucher extends GstVoucher {
  final String status;

  OrderVoucher({
    required super.id,
    required super.companyId,
    required super.voucherNo,
    required super.date,
    required super.partyName,
    required super.financialYear,
    required super.totalAmount,
    super.cgst,
    super.sgst,
    super.igst,
    required super.grandTotal,
    super.narration,
    super.items,
    this.status = 'pending',
  });

  factory OrderVoucher.fromJson(Map<String, dynamic> json) {
    final base = GstVoucher.fromJson(json);
    return OrderVoucher(
      id: base.id, companyId: base.companyId, voucherNo: base.voucherNo,
      date: base.date, partyName: base.partyName, financialYear: base.financialYear,
      totalAmount: base.totalAmount, cgst: base.cgst, sgst: base.sgst,
      igst: base.igst, grandTotal: base.grandTotal, narration: base.narration,
      items: base.items, status: json['status'] ?? 'pending',
    );
  }
}

// ─────────────────────────── ACCOUNTING VOUCHERS ───────────────────────────

/// Receipt / Payment voucher
class CashVoucher {
  final int id;
  final int companyId;
  final String voucherNo;
  final DateTime date;
  final String partyName;
  final String financialYear;
  final double amount;
  final String mode; // cash, bank, cheque
  final String? narration;

  CashVoucher({
    required this.id,
    required this.companyId,
    required this.voucherNo,
    required this.date,
    required this.partyName,
    required this.financialYear,
    required this.amount,
    this.mode = 'cash',
    this.narration,
  });

  factory CashVoucher.fromJson(Map<String, dynamic> json) => CashVoucher(
        id: json['id'],
        companyId: json['companyId'],
        voucherNo: json['voucherNo'],
        date: DateTime.parse(json['date']),
        partyName: json['partyName'],
        financialYear: json['financialYear'],
        amount: double.parse(json['amount'].toString()),
        mode: json['mode'] ?? 'cash',
        narration: json['narration'],
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'companyId': companyId, 'voucherNo': voucherNo,
        'date': date.toIso8601String(), 'partyName': partyName,
        'financialYear': financialYear, 'amount': amount,
        'mode': mode, 'narration': narration,
      };
}

/// Journal voucher
class JournalVoucher {
  final int id;
  final int companyId;
  final String voucherNo;
  final DateTime date;
  final String financialYear;
  final String debitAccount;
  final String creditAccount;
  final double amount;
  final String? narration;

  JournalVoucher({
    required this.id,
    required this.companyId,
    required this.voucherNo,
    required this.date,
    required this.financialYear,
    required this.debitAccount,
    required this.creditAccount,
    required this.amount,
    this.narration,
  });

  factory JournalVoucher.fromJson(Map<String, dynamic> json) => JournalVoucher(
        id: json['id'],
        companyId: json['companyId'],
        voucherNo: json['voucherNo'],
        date: DateTime.parse(json['date']),
        financialYear: json['financialYear'],
        debitAccount: json['debitAccount'],
        creditAccount: json['creditAccount'],
        amount: double.parse(json['amount'].toString()),
        narration: json['narration'],
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'companyId': companyId, 'voucherNo': voucherNo,
        'date': date.toIso8601String(), 'financialYear': financialYear,
        'debitAccount': debitAccount, 'creditAccount': creditAccount,
        'amount': amount, 'narration': narration,
      };
}

// ─────────────────────────── INVENTORY MODELS ───────────────────────────

/// Inventory voucher (Grey Purchase, Mill/Hand Outward/Inward)
class InventoryVoucher {
  final int id;
  final int companyId;
  final String voucherNo;
  final DateTime date;
  final String partyName;
  final String financialYear;
  final String itemName;
  final double quantity;
  final double rate;
  final double amount;
  final double processCharge;
  final String? narration;

  InventoryVoucher({
    required this.id,
    required this.companyId,
    required this.voucherNo,
    required this.date,
    required this.partyName,
    required this.financialYear,
    required this.itemName,
    required this.quantity,
    this.rate = 0,
    this.amount = 0,
    this.processCharge = 0,
    this.narration,
  });

  factory InventoryVoucher.fromJson(Map<String, dynamic> json) => InventoryVoucher(
        id: json['id'],
        companyId: json['companyId'],
        voucherNo: json['voucherNo'],
        date: DateTime.parse(json['date']),
        partyName: json['partyName'] ?? json['millName'] ?? '',
        financialYear: json['financialYear'],
        itemName: json['itemName'],
        quantity: double.parse(json['quantity'].toString()),
        rate: double.parse((json['rate'] ?? 0).toString()),
        amount: double.parse((json['amount'] ?? 0).toString()),
        processCharge: double.parse((json['processCharge'] ?? 0).toString()),
        narration: json['narration'],
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'companyId': companyId, 'voucherNo': voucherNo,
        'date': date.toIso8601String(), 'partyName': partyName,
        'financialYear': financialYear, 'itemName': itemName,
        'quantity': quantity, 'rate': rate, 'amount': amount,
        'processCharge': processCharge, 'narration': narration,
      };
}

// ─────────────────────────── REPORT MODELS ───────────────────────────

/// Ledger entry
class LedgerEntry {
  final DateTime date;
  final String voucherNo;
  final String particular;
  final double debit;
  final double credit;
  final double balance;

  LedgerEntry({required this.date, required this.voucherNo, required this.particular, required this.debit, required this.credit, required this.balance});

  factory LedgerEntry.fromJson(Map<String, dynamic> json) => LedgerEntry(
        date: DateTime.parse(json['date']),
        voucherNo: json['voucherNo'],
        particular: json['particular'],
        debit: double.parse(json['debit'].toString()),
        credit: double.parse(json['credit'].toString()),
        balance: double.parse(json['balance'].toString()),
      );
}

/// Trial Balance row
class TrialBalanceRow {
  final String accountName;
  final String groupName;
  final double debit;
  final double credit;

  TrialBalanceRow({required this.accountName, required this.groupName, required this.debit, required this.credit});

  factory TrialBalanceRow.fromJson(Map<String, dynamic> json) => TrialBalanceRow(
        accountName: json['accountName'],
        groupName: json['groupName'],
        debit: double.parse(json['debit'].toString()),
        credit: double.parse(json['credit'].toString()),
      );
}

/// GST Summary
class GstSummary {
  final double totalCgst;
  final double totalSgst;
  final double totalIgst;
  final double totalTax;
  final double salesTax;
  final double purchaseTax;
  final double netLiability;

  GstSummary({required this.totalCgst, required this.totalSgst, required this.totalIgst, required this.totalTax, required this.salesTax, required this.purchaseTax, required this.netLiability});

  factory GstSummary.fromJson(Map<String, dynamic> json) => GstSummary(
        totalCgst: double.parse(json['totalCgst'].toString()),
        totalSgst: double.parse(json['totalSgst'].toString()),
        totalIgst: double.parse(json['totalIgst'].toString()),
        totalTax: double.parse(json['totalTax'].toString()),
        salesTax: double.parse(json['salesTax'].toString()),
        purchaseTax: double.parse(json['purchaseTax'].toString()),
        netLiability: double.parse(json['netLiability'].toString()),
      );
}

/// Stock Summary row
class StockSummaryRow {
  final String itemName;
  final String unit;
  final double openingQty;
  final double purchaseQty;
  final double salesQty;
  final double closingQty;
  final double stockValue;

  StockSummaryRow({required this.itemName, required this.unit, required this.openingQty, required this.purchaseQty, required this.salesQty, required this.closingQty, required this.stockValue});

  factory StockSummaryRow.fromJson(Map<String, dynamic> json) => StockSummaryRow(
        itemName: json['itemName'],
        unit: json['unit'],
        openingQty: double.parse(json['openingQty'].toString()),
        purchaseQty: double.parse(json['purchaseQty'].toString()),
        salesQty: double.parse(json['salesQty'].toString()),
        closingQty: double.parse(json['closingQty'].toString()),
        stockValue: double.parse(json['stockValue'].toString()),
      );
}
