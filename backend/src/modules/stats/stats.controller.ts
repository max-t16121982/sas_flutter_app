import { Controller, Get, Query } from '@nestjs/common';
import { StatsService } from './stats.service';

export interface MonthlyStat {
  month: string;
  sales: number;
  purchases: number;
}

export interface SummaryStat {
  totalSales: number;
  totalPurchases: number;
}

@Controller('stats')
export class StatsController {
  constructor(private readonly statsService: StatsService) {}

  @Get('monthly')
  getMonthlyStats(
    @Query('companyId') companyId: string,
    @Query('year') year: string,
  ) {
    return this.statsService.getMonthlyStats(companyId, year);
  }

  @Get('summary')
  getSummaryStats(
    @Query('companyId') companyId: string,
    @Query('year') year: string,
  ) {
    return this.statsService.getSummaryStats(companyId, year);
  }
}
