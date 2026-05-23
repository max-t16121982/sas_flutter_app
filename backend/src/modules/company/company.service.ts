import { Injectable } from '@nestjs/common';
import { PrismaService } from '../../prisma/prisma.service';

@Injectable()
export class CompanyService {
  constructor(private prisma: PrismaService) {}

  async seedCompanies() {
    const existingCompanies = await this.prisma.company.count();
    
    if (existingCompanies === 0) {
      await this.prisma.company.createMany({
        data: [
          { name: 'SOFT ACCOUNT SERVICES', division: 'TRADERS' },
          { name: 'SOFT ACCOUNT SYSTEM', division: 'TRADERS' },
          { name: 'THOMAS SOFTWARE SOLUTIONS PVT LTD', division: 'TRADERS' },
        ],
      });
    }
  }

  async getAllCompanies() {
    return this.prisma.company.findMany({
      select: {
        id: true,
        name: true,
        division: true,
      },
      orderBy: {
        name: 'asc',
      },
    });
  }

  async getUserCompanies(userId: number) {
    return this.prisma.userCompany.findMany({
      where: { userId },
      select: {
        id: true,
        financialYear: true,
        company: {
          select: {
            id: true,
            name: true,
            division: true,
          },
        },
      },
      orderBy: {
        createdAt: 'desc',
      },
    });
  }

  async selectCompany(userId: number, companyId: number, financialYear: string) {
    // Check if association already exists
    const existing = await this.prisma.userCompany.findUnique({
      where: {
        userId_companyId_financialYear: {
          userId,
          companyId,
          financialYear,
        },
      },
    });

    if (existing) {
      return existing;
    }

    // Create new association
    const userCompany = await this.prisma.userCompany.create({
      data: {
        userId,
        companyId,
        financialYear,
      },
      include: {
        company: true,
      },
    });

    // Initialize stats if not exists
    await this.prisma.stat.upsert({
      where: {
        userId_companyId_financialYear: {
          userId,
          companyId,
          financialYear,
        },
      },
      update: {},
      create: {
        userId,
        companyId,
        financialYear,
        totalSales: 450000.00,
        totalPurchase: 250000.00,
        totalExpenses: 80000.00,
        profit: 120000.00,
      },
    });

    return userCompany;
  }

  async getCompanyStats(userId: number, companyId: number, financialYear: string) {
    return this.prisma.stat.findUnique({
      where: {
        userId_companyId_financialYear: {
          userId,
          companyId,
          financialYear,
        },
      },
    });
  }
}
