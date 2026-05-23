import { Controller, Get } from '@nestjs/common';
import { ReportsService } from './reports.service';

@Controller('reports')
export class ReportsController {
  constructor(private readonly reportsService: ReportsService) {}

  @Get('ledger') getLedger() { return this.reportsService.getLedger(); }
  @Get('trial-balance') getTrialBalance() { return this.reportsService.getTrialBalance(); }
  @Get('profit-loss') getProfitLoss() { return this.reportsService.getProfitLoss(); }
  @Get('balance-sheet') getBalanceSheet() { return this.reportsService.getBalanceSheet(); }
  @Get('gst') getGstReports() { return this.reportsService.getGstReports(); }
  @Get('stock') getStockReports() { return this.reportsService.getStockReports(); }
}
