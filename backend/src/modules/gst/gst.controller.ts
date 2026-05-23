import { Controller, Get } from '@nestjs/common';
import { GstService } from './gst.service';

@Controller('gst')
export class GstController {
  constructor(private readonly gstService: GstService) {}

  @Get('register') getRegister() { return this.gstService.getRegister(); }
  @Get('gstr1') getGstr1() { return this.gstService.getGstr1(); }
  @Get('gstr2b') getGstr2b() { return this.gstService.getGstr2b(); }
  @Get('gstr3b') getGstr3b() { return this.gstService.getGstr3b(); }
  @Get('gstr9') getGstr9() { return this.gstService.getGstr9(); }
  @Get('eway-bills') getEwayBills() { return this.gstService.getEwayBills(); }
  @Get('einvoices') getEinvoices() { return this.gstService.getEinvoices(); }
}
