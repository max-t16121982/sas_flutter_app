import { Injectable } from '@nestjs/common';

@Injectable()
export class StatsService {
  // In a real app you'd query a DB; here we return static mock data
  private readonly monthlyData = [
    { month: 'Jan', sales: 1200, purchases: 800 },
    { month: 'Feb', sales: 1500, purchases: 950 },
    { month: 'Mar', sales: 1700, purchases: 1100 },
    { month: 'Apr', sales: 1300, purchases: 900 },
    { month: 'May', sales: 1600, purchases: 1000 },
    { month: 'Jun', sales: 1800, purchases: 1200 },
    { month: 'Jul', sales: 1400, purchases: 950 },
    { month: 'Aug', sales: 1750, purchases: 1150 },
    { month: 'Sep', sales: 1650, purchases: 1080 },
    { month: 'Oct', sales: 1900, purchases: 1300 },
    { month: 'Nov', sales: 2000, purchases: 1350 },
    { month: 'Dec', sales: 2100, purchases: 1400 },
  ];

  getMonthlyStats(companyId: string, year: string) {
    // For now ignore filters, return static data
    // Later you can filter based on companyId and year from DB
    return this.monthlyData;
  }

  getSummaryStats(companyId: string, year: string) {
    const totalSales = this.monthlyData.reduce((sum, m) => sum + m.sales, 0);
    const totalPurchases = this.monthlyData.reduce((sum, m) => sum + m.purchases, 0);
    return { totalSales, totalPurchases };
  }
}
