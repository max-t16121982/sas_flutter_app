import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';

@Injectable()
export class InventoryService {
  constructor(private prisma: PrismaService) {}

  getGreyPurchases() { return []; }
  getMillOutwards() { return []; }
  getMillInwards() { return []; }
  getHandOutwards() { return []; }
  getHandInwards() { return []; }
}
