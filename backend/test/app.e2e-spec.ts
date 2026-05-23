import { INestApplication, ValidationPipe } from '@nestjs/common';
import { Test, TestingModule } from '@nestjs/testing';
import request from 'supertest';
import { AppModule } from '../src/app.module';

describe('App (e2e)', () => {
  let app: INestApplication;

  beforeEach(async () => {
    const moduleFixture: TestingModule = await Test.createTestingModule({
      imports: [AppModule],
    }).compile();

    app = moduleFixture.createNestApplication();
    app.useGlobalPipes(new ValidationPipe({ whitelist: true }));
    await app.init();
  });

  afterEach(async () => {
    await app.close();
  });

  it('/auth/register (POST) rejects empty body', () => {
    return request(app.getHttpServer()).post('/auth/register').expect(400);
  });

  it('/auth/login (POST) rejects empty body', () => {
    return request(app.getHttpServer()).post('/auth/login').expect(400);
  });
});
