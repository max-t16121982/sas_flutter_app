import { Controller, Get, Post, Body, UseGuards, Request, Param } from '@nestjs/common';
import { CompanyService } from './company.service';

interface AuthRequest {
  user: {
    userId: number;
    email: string;
  };
}

// Placeholder JWT Guard - in production, implement proper JWT verification
const JwtAuthGuard = (): MethodDecorator => {
  return () => {};
};

@Controller('companies')
export class CompanyController {
  constructor(private companyService: CompanyService) {}

  // Initialize companies (seed data if needed)
  @Post('seed')
  async seedCompanies() {
    await this.companyService.seedCompanies();
    return { message: 'Companies seeded successfully' };
  }

  // Get all companies
  @Get()
  async getAllCompanies() {
    return this.companyService.getAllCompanies();
  }

  // Get user's companies
  @Get('user/:userId')
  async getUserCompanies(@Param('userId') userId: string) {
    return this.companyService.getUserCompanies(parseInt(userId));
  }

  // Select a company
  @Post('select')
  async selectCompany(
    @Body() body: { userId: number; companyId: number; financialYear: string },
  ) {
    const result = await this.companyService.selectCompany(
      body.userId,
      body.companyId,
      body.financialYear,
    );
    return {
      message: 'Company selected successfully',
      data: result,
    };
  }

  // Get company stats
  @Get(':companyId/stats/:userId/:financialYear')
  async getCompanyStats(
    @Param('userId') userId: string,
    @Param('companyId') companyId: string,
    @Param('financialYear') financialYear: string,
  ) {
    return this.companyService.getCompanyStats(
      parseInt(userId),
      parseInt(companyId),
      financialYear,
    );
  }
}
