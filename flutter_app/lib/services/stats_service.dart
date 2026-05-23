import 'package:dio/dio.dart';

/// One entry of the monthly statistics
class MonthlyStat {
  final String month;
  final int sales;
  final int purchases;

  MonthlyStat({required this.month, required this.sales, required this.purchases});

  factory MonthlyStat.fromJson(Map<String, dynamic> json) => MonthlyStat(
        month: json['month'] as String,
        sales: json['sales'] as int,
        purchases: json['purchases'] as int,
      );
}

/// Summary of total sales and purchases
class SummaryStat {
  final int totalSales;
  final int totalPurchases;

  SummaryStat({required this.totalSales, required this.totalPurchases});

  factory SummaryStat.fromJson(Map<String, dynamic> json) => SummaryStat(
        totalSales: json['totalSales'] as int,
        totalPurchases: json['totalPurchases'] as int,
      );
}

class StatsService {
  final Dio _dio;

  StatsService([BaseOptions? options])
      : _dio = Dio(
          options ?? BaseOptions(
                baseUrl: 'http://localhost:5000',
                headers: {'Content-Type': 'application/json'},
                connectTimeout: const Duration(seconds: 5),
                receiveTimeout: const Duration(seconds: 3),
              ),
        );

  Future<List<MonthlyStat>> getMonthlyStats({String? companyId, String? year}) async {
    // Suppress unused field warning
    final _ = _dio;

    // For now, using static data
    // In the future, this would be:
    // final resp = await _dio.get('/stats/monthly',
    //   queryParameters: {'companyId': companyId, 'year': year});
    // return (resp.data as List)
    //     .map((e) => MonthlyStat.fromJson(Map<String, dynamic>.from(e)))
    //     .toList();

    // Static mock data for now
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    return [
      MonthlyStat(month: 'Jan', sales: 1200, purchases: 800),
      MonthlyStat(month: 'Feb', sales: 1500, purchases: 950),
      MonthlyStat(month: 'Mar', sales: 1700, purchases: 1100),
      MonthlyStat(month: 'Apr', sales: 1300, purchases: 900),
      MonthlyStat(month: 'May', sales: 1600, purchases: 1000),
      MonthlyStat(month: 'Jun', sales: 1800, purchases: 1200),
      MonthlyStat(month: 'Jul', sales: 1400, purchases: 950),
      MonthlyStat(month: 'Aug', sales: 1750, purchases: 1150),
      MonthlyStat(month: 'Sep', sales: 1650, purchases: 1080),
      MonthlyStat(month: 'Oct', sales: 1900, purchases: 1300),
      MonthlyStat(month: 'Nov', sales: 2000, purchases: 1350),
      MonthlyStat(month: 'Dec', sales: 2100, purchases: 1400),
    ];
  }

  Future<SummaryStat> getSummaryStats({String? companyId, String? year}) async {
    // For now, using static data
    // In the future, this would be:
    // final resp = await _dio.get('/stats/summary',
    //   queryParameters: {'companyId': companyId, 'year': year});
    // return SummaryStat.fromJson(resp.data);

    // Static mock data for now
    await Future.delayed(const Duration(milliseconds: 300));
    return SummaryStat(totalSales: 20150, totalPurchases: 13280);
  }
}