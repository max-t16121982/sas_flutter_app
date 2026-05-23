import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';

@Injectable()
export class ReportsService {
  constructor(private prisma: PrismaService) {}

  getLedger() { return []; }
  getTrialBalance() { return []; }
  getProfitLoss() { return []; }
  getBalanceSheet() { return []; }
  getGstReports() { return []; }
  getStockReports() { return []; }
}
