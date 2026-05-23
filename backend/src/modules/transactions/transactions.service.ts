import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';

@Injectable()
export class TransactionsService {
  constructor(private prisma: PrismaService) {}

  // Purchase
  getPurchaseOrders() { return []; }
  getPurchaseChallans() { return []; }
  getPurchases() { return []; }
  getPurchaseReturns() { return []; }

  // Sales
  getSalesOrders() { return []; }
  getSalesChallans() { return []; }
  getSales() { return []; }
  getSalesReturns() { return []; }

  // Accounting
  getReceipts() { return []; }
  getPayments() { return []; }
  getJournals() { return []; }
  getDebitNotes() { return []; }
  getCreditNotes() { return []; }
}
