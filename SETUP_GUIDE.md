# SAS App - Complete Setup Guide

Complete professional accounting software with Flutter frontend and NestJS backend.

## 🚀 Quick Start

### Prerequisites
- **Backend**: Node.js 18+, MySQL 8+
- **Frontend**: Flutter 3.7+, Dart 3.0+

---

## Backend Setup

### 1. Database Configuration

Create a `.env` file in the `backend` directory:

```env
DATABASE_URL="mysql://username:password@localhost:3306/sas_app"
JWT_SECRET="your-super-secret-jwt-key-change-this-in-production"
PORT=5000
```

### 2. Database Migration & Seeding

```bash
cd backend

# Install dependencies
npm install

# Run Prisma migrations
npx prisma migrate dev --name init

# Generate Prisma client
npx prisma generate
```

### 3. Seed Companies (Important!)

You can seed the companies either via API or database script.

**Via API (Recommended):**
```bash
curl -X POST http://localhost:5000/api/companies/seed
```

**Manual SQL Script:**
```sql
INSERT INTO sas_app_company (name, division) VALUES 
('SOFT ACCOUNT SERVICES', 'TRADERS'),
('SOFT ACCOUNT SYSTEM', 'TRADERS'),
('THOMAS SOFTWARE SOLUTIONS PVT LTD', 'TRADERS');
```

### 4. Start Backend Server

```bash
# Development mode (with auto-reload)
npm run start:dev

# Production mode
npm run build
npm run start:prod
```

Backend runs at: `http://localhost:5000`

---

## Frontend Setup

### 1. Dependencies Installation

```bash
cd flutter_app

# Get Flutter packages
flutter pub get
```

### 2. Configure API Base URL

The API base URL is configured in `lib/providers/providers.dart`:

```dart
const String API_BASE_URL = 'http://localhost:5000/api';
```

**For production/different server**, update this constant.

### 3. Run Flutter App

```bash
# Run on Android emulator/device
flutter run -d android

# Run on iOS
flutter run -d ios

# Run on Web (debug)
flutter run -d chrome

# Run on Windows
flutter run -d windows

# Run on Web (production)
flutter run -d web --release
```

---

## Testing the Application

### Test Credentials

After setup, test with:

```
Email: test@example.com
Password: password123
```

**Note:** First time requires sign up.

### Test Flow

1. **Sign Up**
   - Enter name, email, password
   - Click "Sign Up"

2. **Login**
   - Enter credentials
   - Click "Login"

3. **Select Company**
   - Choose financial year (2025-2026, 2026-2027, 2027-2028)
   - Select a company from the table/list
   - Click "Select"

4. **Dashboard**
   - View statistics (Sales, Purchase, Expenses, Profit)
   - See charts and analytics
   - Mobile responsive layout

---

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Companies
- `GET /api/companies` - Get all companies
- `POST /api/companies/seed` - Seed initial companies (runs once)
- `GET /api/companies/user/:userId` - Get user's companies
- `POST /api/companies/select` - Select company with financial year
- `GET /api/companies/:companyId/stats/:userId/:financialYear` - Get company stats

### Stats
- `GET /api/stats/monthly?companyId=1&year=2025-2026` - Monthly stats
- `GET /api/stats/summary?companyId=1&year=2025-2026` - Summary stats

---

## Database Schema

### Tables
- `sas_app_user` - User accounts
- `sas_app_company` - Companies
- `sas_app_user_company` - User-Company associations with financial year
- `sas_app_stat` - Financial statistics per user/company/year

---

## Flutter Project Structure

```
lib/
├── main.dart                           # App entry point
├── models/
│   └── models.dart                    # All data models (User, Company, Stats)
├── providers/
│   └── providers.dart                 # Riverpod state management
├── screens/
│   ├── auth/
│   │   └── login_screen.dart         # Login/Register screen
│   ├── company/
│   │   └── select_company_screen.dart # Company selection
│   └── dashboard/
│       └── dashboard_screen.dart      # Main dashboard
└── widgets/
    ├── stat_card.dart                 # Reusable stat card
    └── sidebar_navigation.dart        # Navigation sidebar
```

---

## Backend Project Structure

```
src/
├── main.ts                         # App bootstrap
├── app.module.ts                   # Main module
├── app.controller.ts               # Root controller
├── prisma/
│   ├── prisma.module.ts           # Prisma configuration
│   └── prisma.service.ts          # Prisma service
└── modules/
    ├── auth/                       # Authentication
    │   ├── auth.module.ts
    │   ├── auth.service.ts
    │   ├── auth.controller.ts
    │   └── dto/
    │       ├── login.dto.ts
    │       └── register.dto.ts
    ├── company/                    # Company management
    │   ├── company.module.ts
    │   ├── company.service.ts
    │   └── company.controller.ts
    └── stats/                      # Statistics
        ├── stats.module.ts
        ├── stats.service.ts
        └── stats.controller.ts
```

---

## Features Implemented

### ✅ Backend
- [x] User Authentication (Register/Login)
- [x] JWT Token Management
- [x] Company Management
- [x] User-Company Associations
- [x] Financial Year Management
- [x] Statistics/Dashboard Data
- [x] Database Seeding
- [x] CORS Enabled
- [x] Input Validation

### ✅ Frontend
- [x] Professional Login/Sign Up UI
- [x] Company Selection Screen
- [x] Dashboard with Statistics
- [x] Responsive Design (Mobile/Tablet/Desktop)
- [x] State Management with Riverpod
- [x] Charts & Analytics (PieChart, BarChart)
- [x] Professional Color Scheme
- [x] Error Handling
- [x] Token-based Authentication

---

## Responsive Breakpoints

- **Mobile**: < 600px width
- **Tablet**: 600px - 1200px width
- **Desktop**: > 1200px width

All screens adapt to these breakpoints automatically.

---

## Troubleshooting

### Backend Issues

**Port 5000 already in use:**
```bash
# Kill process on port 5000
lsof -ti:5000 | xargs kill -9  # macOS/Linux
# or change PORT in .env
```

**Database connection error:**
- Verify MySQL is running
- Check DATABASE_URL in .env
- Ensure database exists

**JWT_SECRET not set:**
```bash
# Set in .env before running
JWT_SECRET="change-this-secret"
```

### Flutter Issues

**API Connection Error:**
- Ensure backend is running on port 5000
- Check API_BASE_URL in `lib/providers/providers.dart`
- Verify firewall allows connections

**SharedPreferences Error:**
- This is normal on first run
- Auto-initializes with first HTTP call

**Chart not rendering:**
- Ensure `fl_chart` package is installed: `flutter pub get`

---

## Production Deployment

### Backend
1. Update `.env` with production database
2. Set strong `JWT_SECRET`
3. Build: `npm run build`
4. Run: `npm run start:prod`
5. Use process manager (PM2, forever, etc.)

### Frontend
1. Update `API_BASE_URL` to production endpoint
2. Build release: `flutter build web --release`
3. Deploy to hosting (Netlify, Vercel, Firebase, etc.)

---

## Support & Notes

- **CORS**: Enabled for all origins (update in production)
- **Passwords**: Bcrypt hashed
- **Tokens**: JWT with 7-day expiry
- **Charts**: Dummy data, easily replaceable with real DB queries
- **Mobile**: Tested on Android/iOS, responsive on all sizes

---

**Happy Accounting! 📊**
