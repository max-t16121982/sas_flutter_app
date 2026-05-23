import { Controller, Get } from '@nestjs/common';

@Controller()
export class AppController {
  @Get()
  root() {
    return {
      name: 'SAS App API',
      status: 'running',
      endpoints: {
        register: 'POST /auth/register',
        login: 'POST /auth/login',
      },
      note: 'Use the Flutter app for sign up and login. These routes accept POST with JSON only.',
    };
  }

  @Get('health')
  health() {
    return { status: 'ok' };
  }
}
