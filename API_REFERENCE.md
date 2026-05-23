# API Reference & Test Guide

## Quick API Testing with cURL

### 1. Health Check
```bash
curl http://localhost:5000/health
```

### 2. Initialize Companies (Run Once)
```bash
curl -X POST http://localhost:5000/api/companies/seed
```

### 3. Sign Up User
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Test User",
    "email": "test@example.com",
    "password": "password123"
  }'
```

### 4. Login User
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

Response:
```json
{
  "message": "Login successful",
  "token": "eyJhbGc...",
  "user": {
    "id": 1,
    "name": "Test User",
    "email": "test@example.com",
    "createdAt": "2025-05-21T..."
  },
  "companies": []
}
```

### 5. Get All Companies
```bash
curl http://localhost:5000/api/companies
```

### 6. Select Company
```bash
curl -X POST http://localhost:5000/api/companies/select \
  -H "Content-Type: application/json" \
  -d '{
    "userId": 1,
    "companyId": 1,
    "financialYear": "2025-2026"
  }'
```

### 7. Get Company Stats
```bash
curl http://localhost:5000/api/companies/1/stats/1/2025-2026
```

---

## JSON Request/Response Examples

### Register Response
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "user": {
    "id": 1,
    "name": "John Doe",
    "email": "john@example.com",
    "createdAt": "2025-05-21T10:30:00.000Z"
  }
}
```

### Company Selection Response
```json
{
  "message": "Company selected successfully",
  "data": {
    "id": 1,
    "userId": 1,
    "companyId": 1,
    "financialYear": "2025-2026",
    "createdAt": "2025-05-21T10:35:00.000Z",
    "company": {
      "id": 1,
      "name": "SOFT ACCOUNT SERVICES",
      "division": "TRADERS"
    }
  }
}
```

### Stats Response
```json
{
  "id": 1,
  "userId": 1,
  "companyId": 1,
  "financialYear": "2025-2026",
  "totalSales": "450000.00",
  "totalPurchase": "250000.00",
  "totalExpenses": "80000.00",
  "profit": "120000.00",
  "createdAt": "2025-05-21T10:35:00.000Z",
  "updatedAt": "2025-05-21T10:35:00.000Z"
}
```

---

## Test Scenarios

### Scenario 1: New User Sign Up & Company Selection
1. Sign up with email: `newuser@test.com`, password: `test123`
2. Seed companies: `POST /companies/seed`
3. Get companies: `GET /companies`
4. Select company: `POST /companies/select` with `companyId: 1`
5. Get stats: `GET /companies/1/stats/:userId/2025-2026`

### Scenario 2: Existing User Login
1. Login with: `email: test@example.com`, `password: password123`
2. Receive companies list in response
3. Select company from list
4. View dashboard stats

### Scenario 3: Multiple Financial Years
1. Select company with year: `2025-2026`
2. View stats for 2025-2026
3. Select same company with year: `2026-2027`
4. Stats automatically adjust for new year

---

## Frontend Testing Checklist

### Login Screen
- [ ] Sign up with new account works
- [ ] Login with existing account works
- [ ] Password visibility toggle works
- [ ] Form validation displays errors
- [ ] Responsive on mobile (< 600px)
- [ ] Responsive on tablet (600-1200px)
- [ ] Responsive on desktop (> 1200px)

### Company Selection
- [ ] Companies load from API
- [ ] Financial year dropdown works
- [ ] Row selection highlights correctly
- [ ] Select button enabled only when company selected
- [ ] Company selection saves to storage
- [ ] Navigation to dashboard on confirm

### Dashboard
- [ ] Stats cards display all 4 metrics
- [ ] Charts render without errors
- [ ] Mobile pie chart displays
- [ ] Desktop shows both charts
- [ ] Refresh button updates data
- [ ] User info displays in app bar
- [ ] Logout clears all data

---

## Common Error Messages

| Error | Cause | Solution |
|-------|-------|----------|
| "Invalid email or password" | User not found or wrong password | Create account or check credentials |
| "Email already exists" | Email used for another account | Use different email or login |
| "Missing selection data" | Company not selected | Go back and select company |
| "Connection refused" | Backend not running | Start backend: `npm run start:dev` |
| "Network Error" | API unreachable | Check API_BASE_URL config |

---

## Environment Variables Reference

### Backend (.env)
```env
DATABASE_URL=mysql://user:password@localhost:3306/sas_app
JWT_SECRET=your-secret-key
PORT=5000
NODE_ENV=development
```

### Frontend (lib/providers/providers.dart)
```dart
const String API_BASE_URL = 'http://localhost:5000/api';
```

---

## Performance Metrics

- **Login Response**: < 500ms
- **Company List Load**: < 300ms
- **Dashboard Load**: < 1000ms (with charts)
- **Chart Render**: < 2s
- **Mobile Responsiveness**: Instant

---

## Support

For issues or questions:
1. Check SETUP_GUIDE.md for detailed setup
2. Verify all services running (Backend on :5000)
3. Check database connection
4. Review console logs for errors
5. Test API with cURL commands above
