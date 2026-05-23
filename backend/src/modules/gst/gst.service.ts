import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';

@Injectable()
export class GstService {
  constructor(private prisma: PrismaService) {}

  getRegister() { return []; }
  getGstr1() { return []; }
  getGstr2b() { return []; }
  getGstr3b() { return []; }
  getGstr9() { return []; }
  getEwayBills() { return []; }
  getEinvoices() { return []; }
}
