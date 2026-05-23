import { Controller, Get } from '@nestjs/common';
import { InventoryService } from './inventory.service';

@Controller('inventory')
export class InventoryController {
  constructor(private readonly inventoryService: InventoryService) {}

  @Get('grey-purchases') getGreyPurchases() { return this.inventoryService.getGreyPurchases(); }
  @Get('mill-outwards') getMillOutwards() { return this.inventoryService.getMillOutwards(); }
  @Get('mill-inwards') getMillInwards() { return this.inventoryService.getMillInwards(); }
  @Get('hand-outwards') getHandOutwards() { return this.inventoryService.getHandOutwards(); }
  @Get('hand-inwards') getHandInwards() { return this.inventoryService.getHandInwards(); }
}
