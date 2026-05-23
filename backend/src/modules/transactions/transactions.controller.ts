import { Controller, Get } from '@nestjs/common';
import { TransactionsService } from './transactions.service';

@Controller('transactions')
export class TransactionsController {
  constructor(private readonly transactionsService: TransactionsService) {}

  @Get('purchase-orders') getPurchaseOrders() { return this.transactionsService.getPurchaseOrders(); }
  @Get('purchase-challans') getPurchaseChallans() { return this.transactionsService.getPurchaseChallans(); }
  @Get('purchases') getPurchases() { return this.transactionsService.getPurchases(); }
  @Get('purchase-returns') getPurchaseReturns() { return this.transactionsService.getPurchaseReturns(); }

  @Get('sales-orders') getSalesOrders() { return this.transactionsService.getSalesOrders(); }
  @Get('sales-challans') getSalesChallans() { return this.transactionsService.getSalesChallans(); }
  @Get('sales') getSales() { return this.transactionsService.getSales(); }
  @Get('sales-returns') getSalesReturns() { return this.transactionsService.getSalesReturns(); }

  @Get('receipts') getReceipts() { return this.transactionsService.getReceipts(); }
  @Get('payments') getPayments() { return this.transactionsService.getPayments(); }
  @Get('journals') getJournals() { return this.transactionsService.getJournals(); }
  @Get('debit-notes') getDebitNotes() { return this.transactionsService.getDebitNotes(); }
  @Get('credit-notes') getCreditNotes() { return this.transactionsService.getCreditNotes(); }
}
