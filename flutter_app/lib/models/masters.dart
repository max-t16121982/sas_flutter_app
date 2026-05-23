// ─────────────────────────── MASTER MODELS ───────────────────────────

/// Session Master - Financial year sessions
class SessionMaster {
  final int id;
  final int companyId;
  final String financialYear;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  SessionMaster({
    required this.id,
    required this.companyId,
    required this.financialYear,
    required this.startDate,
    required this.endDate,
    this.isActive = true,
  });

  factory SessionMaster.fromJson(Map<String, dynamic> json) => SessionMaster(
        id: json['id'],
        companyId: json['companyId'],
        financialYear: json['financialYear'],
        startDate: DateTime.parse(json['startDate']),
        endDate: DateTime.parse(json['endDate']),
        isActive: json['isActive'] ?? true,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'companyId': companyId,
        'financialYear': financialYear,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'isActive': isActive,
      };
}

/// Account Group - hierarchical classification
class AccountGroup {
  final int id;
  final int companyId;
  final String name;
  final int? parentId;
  final String type; // assets, liabilities, income, expense

  AccountGroup({
    required this.id,
    required this.companyId,
    required this.name,
    this.parentId,
    required this.type,
  });

  factory AccountGroup.fromJson(Map<String, dynamic> json) => AccountGroup(
        id: json['id'],
        companyId: json['companyId'],
        name: json['name'],
        parentId: json['parentId'],
        type: json['type'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'companyId': companyId,
        'name': name,
        'parentId': parentId,
        'type': type,
      };
}

/// Account - Ledger accounts (parties, banks, expenses)
class AccountMaster {
  final int id;
  final int companyId;
  final String name;
  final int accountGroupId;
  final String? gstNumber;
  final String? address;
  final String? city;
  final String? state;
  final String? pinCode;
  final String? phone;
  final String? email;
  final String? panNumber;

  AccountMaster({
    required this.id,
    required this.companyId,
    required this.name,
    required this.accountGroupId,
    this.gstNumber,
    this.address,
    this.city,
    this.state,
    this.pinCode,
    this.phone,
    this.email,
    this.panNumber,
  });

  factory AccountMaster.fromJson(Map<String, dynamic> json) => AccountMaster(
        id: json['id'],
        companyId: json['companyId'],
        name: json['name'],
        accountGroupId: json['accountGroupId'],
        gstNumber: json['gstNumber'],
        address: json['address'],
        city: json['city'],
        state: json['state'],
        pinCode: json['pinCode'],
        phone: json['phone'],
        email: json['email'],
        panNumber: json['panNumber'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'companyId': companyId,
        'name': name,
        'accountGroupId': accountGroupId,
        'gstNumber': gstNumber,
        'address': address,
        'city': city,
        'state': state,
        'pinCode': pinCode,
        'phone': phone,
        'email': email,
        'panNumber': panNumber,
      };
}

/// Opening Balance
class OpeningBalance {
  final int id;
  final int companyId;
  final int accountId;
  final String financialYear;
  final double debit;
  final double credit;
  final String? accountName;

  OpeningBalance({
    required this.id,
    required this.companyId,
    required this.accountId,
    required this.financialYear,
    required this.debit,
    required this.credit,
    this.accountName,
  });

  factory OpeningBalance.fromJson(Map<String, dynamic> json) => OpeningBalance(
        id: json['id'],
        companyId: json['companyId'],
        accountId: json['accountId'],
        financialYear: json['financialYear'],
        debit: double.parse(json['debit'].toString()),
        credit: double.parse(json['credit'].toString()),
        accountName: json['accountName'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'companyId': companyId,
        'accountId': accountId,
        'financialYear': financialYear,
        'debit': debit,
        'credit': credit,
      };
}

/// Item Group
class ItemGroup {
  final int id;
  final int companyId;
  final String name;

  ItemGroup({required this.id, required this.companyId, required this.name});

  factory ItemGroup.fromJson(Map<String, dynamic> json) => ItemGroup(
        id: json['id'],
        companyId: json['companyId'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'name': name};
}

/// Item Sub Group
class ItemSubGroup {
  final int id;
  final int companyId;
  final int itemGroupId;
  final String name;

  ItemSubGroup({required this.id, required this.companyId, required this.itemGroupId, required this.name});

  factory ItemSubGroup.fromJson(Map<String, dynamic> json) => ItemSubGroup(
        id: json['id'],
        companyId: json['companyId'],
        itemGroupId: json['itemGroupId'],
        name: json['name'],
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'itemGroupId': itemGroupId, 'name': name};
}

/// Item Master
class ItemMasterModel {
  final int id;
  final int companyId;
  final String name;
  final int itemGroupId;
  final int? itemSubGroupId;
  final int? hsnSacId;
  final String unit;
  final double rate;
  final double gstRate;
  final double openingStock;

  ItemMasterModel({
    required this.id,
    required this.companyId,
    required this.name,
    required this.itemGroupId,
    this.itemSubGroupId,
    this.hsnSacId,
    this.unit = 'PCS',
    this.rate = 0,
    this.gstRate = 0,
    this.openingStock = 0,
  });

  factory ItemMasterModel.fromJson(Map<String, dynamic> json) => ItemMasterModel(
        id: json['id'],
        companyId: json['companyId'],
        name: json['name'],
        itemGroupId: json['itemGroupId'],
        itemSubGroupId: json['itemSubGroupId'],
        hsnSacId: json['hsnSacId'],
        unit: json['unit'] ?? 'PCS',
        rate: double.parse(json['rate'].toString()),
        gstRate: double.parse(json['gstRate'].toString()),
        openingStock: double.parse((json['openingStock'] ?? 0).toString()),
      );

  Map<String, dynamic> toJson() => {
        'id': id, 'companyId': companyId, 'name': name,
        'itemGroupId': itemGroupId, 'itemSubGroupId': itemSubGroupId,
        'hsnSacId': hsnSacId, 'unit': unit, 'rate': rate,
        'gstRate': gstRate, 'openingStock': openingStock,
      };
}

/// Category Tax Master
class CategoryTax {
  final int id;
  final int companyId;
  final String name;
  final double cgst;
  final double sgst;
  final double igst;

  CategoryTax({required this.id, required this.companyId, required this.name, required this.cgst, required this.sgst, required this.igst});

  factory CategoryTax.fromJson(Map<String, dynamic> json) => CategoryTax(
        id: json['id'], companyId: json['companyId'], name: json['name'],
        cgst: double.parse(json['cgst'].toString()),
        sgst: double.parse(json['sgst'].toString()),
        igst: double.parse(json['igst'].toString()),
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'name': name, 'cgst': cgst, 'sgst': sgst, 'igst': igst};
}

/// HSN/SAC Master
class HsnSac {
  final int id;
  final int companyId;
  final String code;
  final String? description;
  final double gstRate;

  HsnSac({required this.id, required this.companyId, required this.code, this.description, required this.gstRate});

  factory HsnSac.fromJson(Map<String, dynamic> json) => HsnSac(
        id: json['id'], companyId: json['companyId'], code: json['code'],
        description: json['description'],
        gstRate: double.parse(json['gstRate'].toString()),
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'code': code, 'description': description, 'gstRate': gstRate};
}

/// Transporter Master
class TransporterMasterModel {
  final int id;
  final int companyId;
  final String name;
  final String? gstNumber;
  final String? vehicleNo;
  final String? contact;
  final String? address;

  TransporterMasterModel({required this.id, required this.companyId, required this.name, this.gstNumber, this.vehicleNo, this.contact, this.address});

  factory TransporterMasterModel.fromJson(Map<String, dynamic> json) => TransporterMasterModel(
        id: json['id'], companyId: json['companyId'], name: json['name'],
        gstNumber: json['gstNumber'], vehicleNo: json['vehicleNo'],
        contact: json['contact'], address: json['address'],
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'name': name, 'gstNumber': gstNumber, 'vehicleNo': vehicleNo, 'contact': contact, 'address': address};
}

/// City Master
class CityMasterModel {
  final int id;
  final int companyId;
  final String name;
  final String? state;
  final String? pinCode;

  CityMasterModel({required this.id, required this.companyId, required this.name, this.state, this.pinCode});

  factory CityMasterModel.fromJson(Map<String, dynamic> json) => CityMasterModel(
        id: json['id'], companyId: json['companyId'], name: json['name'],
        state: json['state'], pinCode: json['pinCode'],
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'name': name, 'state': state, 'pinCode': pinCode};
}

/// Haste Master
class HasteMasterModel {
  final int id;
  final int companyId;
  final String name;
  final String? details;

  HasteMasterModel({required this.id, required this.companyId, required this.name, this.details});

  factory HasteMasterModel.fromJson(Map<String, dynamic> json) => HasteMasterModel(
        id: json['id'], companyId: json['companyId'], name: json['name'], details: json['details'],
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'name': name, 'details': details};
}

/// Salesman Master
class SalesmanMasterModel {
  final int id;
  final int companyId;
  final String name;
  final String? phone;
  final double commission;
  final String? area;

  SalesmanMasterModel({required this.id, required this.companyId, required this.name, this.phone, this.commission = 0, this.area});

  factory SalesmanMasterModel.fromJson(Map<String, dynamic> json) => SalesmanMasterModel(
        id: json['id'], companyId: json['companyId'], name: json['name'],
        phone: json['phone'],
        commission: double.parse((json['commission'] ?? 0).toString()),
        area: json['area'],
      );

  Map<String, dynamic> toJson() => {'id': id, 'companyId': companyId, 'name': name, 'phone': phone, 'commission': commission, 'area': area};
}
