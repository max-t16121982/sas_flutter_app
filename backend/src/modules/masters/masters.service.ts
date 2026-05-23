import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';

@Injectable()
export class MastersService {
  constructor(private prisma: PrismaService) {}

  // Session
  getSessions() { return [{ id: 1, name: '2025-2026', startDate: '2025-04-01', endDate: '2026-03-31' }]; }
  // Account Group
  getAccountGroups() { return [{ id: 1, name: 'Sundry Debtors' }, { id: 2, name: 'Sundry Creditors' }]; }
  // Accounts
  getAccounts() { return [{ id: 1, name: 'Patel & Sons', groupId: 1 }, { id: 2, name: 'ABC Textiles', groupId: 2 }]; }
  // Item Group
  getItemGroups() { return [{ id: 1, name: 'Cotton' }, { id: 2, name: 'Polyester' }]; }
  // Items
  getItems() { return [{ id: 1, name: 'Cotton Grey 40s', groupId: 1 }, { id: 2, name: 'Polyester Grey', groupId: 2 }]; }
  // Categories/Tax
  getCategories() { return [{ id: 1, name: 'Taxable 5%', taxRate: 5 }, { id: 2, name: 'Exempt', taxRate: 0 }]; }
  // HSN/SAC
  getHsnSac() { return [{ id: 1, code: '5208', description: 'Woven fabrics of cotton' }]; }
  // Transporter
  getTransporters() { return [{ id: 1, name: 'Fast Track Logistics', gstin: '24AAACT1234A1Z5' }]; }
  // City
  getCities() { return [{ id: 1, name: 'Surat', state: 'Gujarat' }, { id: 2, name: 'Mumbai', state: 'Maharashtra' }]; }
  // Haste
  getHastes() { return [{ id: 1, name: 'Direct' }, { id: 2, name: 'Agent Broker' }]; }
  // Salesman
  getSalesmen() { return [{ id: 1, name: 'Ramesh Patel' }, { id: 2, name: 'Suresh Kumar' }]; }
}
