import { Controller, Get } from '@nestjs/common';
import { MastersService } from './masters.service';

@Controller('masters')
export class MastersController {
  constructor(private readonly mastersService: MastersService) {}

  @Get('sessions') getSessions() { return this.mastersService.getSessions(); }
  @Get('account-groups') getAccountGroups() { return this.mastersService.getAccountGroups(); }
  @Get('accounts') getAccounts() { return this.mastersService.getAccounts(); }
  @Get('item-groups') getItemGroups() { return this.mastersService.getItemGroups(); }
  @Get('items') getItems() { return this.mastersService.getItems(); }
  @Get('categories') getCategories() { return this.mastersService.getCategories(); }
  @Get('hsn-sac') getHsnSac() { return this.mastersService.getHsnSac(); }
  @Get('transporters') getTransporters() { return this.mastersService.getTransporters(); }
  @Get('cities') getCities() { return this.mastersService.getCities(); }
  @Get('hastes') getHastes() { return this.mastersService.getHastes(); }
  @Get('salesmen') getSalesmen() { return this.mastersService.getSalesmen(); }
}
