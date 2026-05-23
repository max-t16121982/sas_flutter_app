// User model
class User {
  final int id;
  final String name;
  final String email;
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

// Company model
class Company {
  final int id;
  final String name;
  final String division;

  Company({
    required this.id,
    required this.name,
    required this.division,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      name: json['name'],
      division: json['division'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'division': division,
    };
  }
}

// User Company (with financial year) model
class UserCompany {
  final int userCompanyId;
  final int companyId;
  final String companyName;
  final String division;
  final String financialYear;

  UserCompany({
    required this.userCompanyId,
    required this.companyId,
    required this.companyName,
    required this.division,
    required this.financialYear,
  });

  factory UserCompany.fromJson(Map<String, dynamic> json) {
    return UserCompany(
      userCompanyId: json['userCompanyId'],
      companyId: json['companyId'],
      companyName: json['companyName'],
      division: json['division'],
      financialYear: json['financialYear'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userCompanyId': userCompanyId,
      'companyId': companyId,
      'companyName': companyName,
      'division': division,
      'financialYear': financialYear,
    };
  }
}

// Stats model
class Stats {
  final int id;
  final int userId;
  final int companyId;
  final String financialYear;
  final double totalSales;
  final double totalPurchase;
  final double totalExpenses;
  final double profit;

  Stats({
    required this.id,
    required this.userId,
    required this.companyId,
    required this.financialYear,
    required this.totalSales,
    required this.totalPurchase,
    required this.totalExpenses,
    required this.profit,
  });

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      id: json['id'],
      userId: json['userId'],
      companyId: json['companyId'],
      financialYear: json['financialYear'],
      totalSales: double.parse(json['totalSales'].toString()),
      totalPurchase: double.parse(json['totalPurchase'].toString()),
      totalExpenses: double.parse(json['totalExpenses'].toString()),
      profit: double.parse(json['profit'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'companyId': companyId,
      'financialYear': financialYear,
      'totalSales': totalSales,
      'totalPurchase': totalPurchase,
      'totalExpenses': totalExpenses,
      'profit': profit,
    };
  }
}

// Auth response model
class AuthResponse {
  final String token;
  final User user;
  final List<UserCompany>? companies;

  AuthResponse({
    required this.token,
    required this.user,
    this.companies,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'],
      user: User.fromJson(json['user']),
      companies: (json['companies'] as List?)
          ?.map((c) => UserCompany.fromJson(c))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': user.toJson(),
      'companies': companies?.map((c) => c.toJson()).toList(),
    };
  }
}
