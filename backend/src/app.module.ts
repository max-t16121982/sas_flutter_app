import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { AppController } from './app.controller';
import { PrismaModule } from './prisma/prisma.module';
import { AuthModule } from './modules/auth/auth.module';
import { StatsModule } from './modules/stats/stats.module';
import { CompanyModule } from './modules/company/company.module';
import { MastersModule } from './modules/masters/masters.module';
import { TransactionsModule } from './modules/transactions/transactions.module';
import { InventoryModule } from './modules/inventory/inventory.module';
import { GstModule } from './modules/gst/gst.module';
import { ReportsModule } from './modules/reports/reports.module';

@Module({
  controllers: [AppController],
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
    }),
    PrismaModule,
    AuthModule,
    StatsModule,
    CompanyModule,
    MastersModule,
    TransactionsModule,
    InventoryModule,
    GstModule,
    ReportsModule,
  ],
})
export class AppModule {}
