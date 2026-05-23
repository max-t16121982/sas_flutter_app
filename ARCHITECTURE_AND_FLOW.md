# SAS App - User Flow & Architecture

## 🔄 Application Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                     SAS App User Flow                        │
└─────────────────────────────────────────────────────────────┘

                    ┌──────────────────┐
                    │   Start App      │
                    └────────┬─────────┘
                             │
                    ┌────────▼─────────┐
                    │  Login Screen    │
                    │ (Responsive UI)  │
                    └────────┬─────────┘
                             │
                    ┌────────▼────────────┐
                    │  Choose Sign Up or  │
                    │      Login          │
                    └────────┬────────────┘
                             │
        ┌────────────────────┴────────────────────┐
        │                                         │
   ┌────▼────┐                              ┌────▼────┐
   │ Sign Up  │                              │  Login   │
   └────┬────┘                              └────┬────┘
        │                                        │
        │  POST /auth/register                   │  POST /auth/login
        │  {name, email, password}               │  {email, password}
        │                                        │
        └────────────────┬─────────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │  Store JWT Token                  │
        │  Store User Info                  │
        │  SharedPreferences                │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │  Company Selection Screen         │
        │  - Select Financial Year          │
        │  - List Companies (Table/List)    │
        │  - Responsive Layout              │
        └────────────────┬──────────────────┘
                         │
                    ┌────▼─────────────┐
                    │  User Selects:   │
                    │ - Company        │
                    │ - Financial Year │
                    └────┬─────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │  POST /companies/select           │
        │  {userId, companyId, year}        │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │  Save Selection                   │
        │  SharedPreferences:               │
        │  - companyId                      │
        │  - financialYear                  │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │  Dashboard Screen                 │
        │  - Load Stats                     │
        │  - Display Cards                  │
        │  - Show Charts                    │
        │  - Responsive Layout              │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │  GET /companies/:id/stats/...     │
        │  Returns: Sales, Purchase,        │
        │          Expenses, Profit         │
        └────────────────┬──────────────────┘
                         │
        ┌────────────────▼──────────────────┐
        │  Display:                         │
        │  - 4 Stat Cards                   │
        │  - Pie Chart                      │
        │  - Bar Chart                      │
        │  - Navigation Menu                │
        └────────────────┬──────────────────┘
                         │
                    ┌────▼──────────┐
                    │  User Actions │
                    └────┬──────────┘
                         │
            ┌────────────┬┴────────────┬───────────┐
            │            │            │           │
        ┌───▼──┐    ┌────▼──┐    ┌───▼──┐    ┌──▼───┐
        │View  │    │Refresh│    │Menu  │    │Logout│
        │Stats │    │Data   │    │Items │    │      │
        └──────┘    └───────┘    └──────┘    └──┬───┘
                                                  │
                                    ┌─────────────▼─┐
                                    │  Back to      │
                                    │  Login        │
                                    └───────────────┘
```

---

## 🏗️ System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                          CLIENT LAYER                            │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │               Flutter Application                          │ │
│  │  ┌──────────────────────────────────────────────────────┐ │ │
│  │  │              Screens                                 │ │ │
│  │  │  • Login Screen          • Company Selection        │ │ │
│  │  │  • Dashboard Screen      • Stats Display            │ │ │
│  │  └──────────────────────────────────────────────────────┘ │ │
│  │  ┌──────────────────────────────────────────────────────┐ │ │
│  │  │          State Management (Riverpod)                 │ │ │
│  │  │  • AuthNotifier         • CompanySelectionNotifier   │ │ │
│  │  │  • DashboardNotifier                                 │ │ │
│  │  └──────────────────────────────────────────────────────┘ │ │
│  │  ┌──────────────────────────────────────────────────────┐ │ │
│  │  │          Local Storage                               │ │ │
│  │  │  • Token, User Info      • Selected Company & Year   │ │ │
│  │  │  (SharedPreferences)                                 │ │ │
│  │  └──────────────────────────────────────────────────────┘ │ │
│  │  ┌──────────────────────────────────────────────────────┐ │ │
│  │  │          HTTP Client (Dio)                           │ │ │
│  │  │  • REST API calls        • JWT Token management      │ │ │
│  │  │  • Error handling                                    │ │ │
│  │  └──────────────────────────────────────────────────────┘ │ │
│  └────────────────────────────────────────────────────────────┘ │
│                            ▲                                     │
│                            │ HTTP                               │
│                            │ REST API                           │
│                            │ JSON                               │
│                            ▼                                     │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                      API LAYER (Backend)                         │
│                         NestJS                                   │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │           Controllers (Request Handlers)                   │ │
│  │  • AuthController        • CompanyController              │ │
│  │  • StatsController                                         │ │
│  └────────────────────────────────────────────────────────────┘ │
│                            ▲                                     │
│                            │                                     │
│  ┌────────────────────────▼────────────────────────────────────┐ │
│  │           Services (Business Logic)                         │ │
│  │  • AuthService           • CompanyService                  │ │
│  │  • StatsService                                            │ │
│  └────────────────────────────────────────────────────────────┘ │
│                            ▲                                     │
│                            │                                     │
│  ┌────────────────────────▼────────────────────────────────────┐ │
│  │           Modules (Organization)                           │ │
│  │  • AuthModule            • CompanyModule                   │ │
│  │  • StatsModule           • PrismaModule                    │ │
│  └────────────────────────────────────────────────────────────┘ │
│                            ▲                                     │
│                            │                                     │
│  ┌────────────────────────▼────────────────────────────────────┐ │
│  │           Middleware & Guards                              │ │
│  │  • CORS                  • Validation                      │ │
│  │  • Error Handling                                          │ │
│  └────────────────────────────────────────────────────────────┘ │
│                            ▲                                     │
│                            │ Prisma ORM                         │
│                            │ SQL Queries                        │
│                            │ Transactions                       │
│                            ▼                                     │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                    DATA LAYER (Database)                         │
│                        MySQL 8.0+                                │
│                                                                   │
│  ┌────────────────────────────────────────────────────────────┐ │
│  │           Tables                                           │ │
│  │  ┌──────────────────┐                                      │ │
│  │  │  sas_app_user    │                                      │ │
│  │  │  • id            │                                      │ │
│  │  │  • name          │                                      │ │
│  │  │  • email         │                                      │ │
│  │  │  • password      │                                      │ │
│  │  │  • createdAt     │                                      │ │
│  │  └──────────────────┘                                      │ │
│  │                                                             │ │
│  │  ┌──────────────────┐    ┌──────────────────┐             │ │
│  │  │ sas_app_company  │    │sas_app_user_co.. │             │ │
│  │  │ • id             │    │ • id             │             │ │
│  │  │ • name           │◄───│ • userId         │             │ │
│  │  │ • division       │    │ • companyId      │             │ │
│  │  │ • createdAt      │    │ • financialYear  │             │ │
│  │  └──────────────────┘    │ • createdAt      │             │ │
│  │                          └──────────────────┘             │ │
│  │                                    │                       │ │
│  │                          ┌─────────▼──────────┐            │ │
│  │                          │   sas_app_stat     │            │ │
│  │                          │   • id             │            │ │
│  │                          │   • userId         │            │ │
│  │                          │   • companyId      │            │ │
│  │                          │   • financialYear  │            │ │
│  │                          │   • totalSales     │            │ │
│  │                          │   • totalPurchase  │            │ │
│  │                          │   • totalExpenses  │            │ │
│  │                          │   • profit         │            │ │
│  │                          │   • createdAt      │            │ │
│  │                          │   • updatedAt      │            │ │
│  │                          └────────────────────┘            │ │
│  └────────────────────────────────────────────────────────────┘ │
│                                                                   │
│  Relationships:                                                  │
│  • User ──one-to-many──► UserCompany                            │
│  • Company ──one-to-many──► UserCompany                         │
│  • UserCompany ──one-to-one──► Stat                             │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## 📊 Data Flow Diagram

```
LOGIN FLOW:
┌────────────┐
│ User Input │
└─────┬──────┘
      │ Email, Password
      ▼
┌──────────────────────┐
│ Frontend Validation  │
└─────┬────────────────┘
      │ Valid
      ▼
┌──────────────────────┐
│ POST /auth/login     │
└─────┬────────────────┘
      │
      ▼
┌──────────────────────┐
│ Backend Validation   │
└─────┬────────────────┘
      │
      ▼
┌──────────────────────┐
│ Find User in DB      │
└─────┬────────────────┘
      │
      ▼
┌──────────────────────┐
│ Compare Password     │ (bcrypt)
└─────┬────────────────┘
      │ Match
      ▼
┌──────────────────────┐
│ Generate JWT Token   │
└─────┬────────────────┘
      │
      ▼
┌──────────────────────────────┐
│ Get User Companies           │
│ (JOIN with UserCompany table)│
└─────┬────────────────────────┘
      │
      ▼
┌──────────────────────────────────┐
│ Return: Token + User + Companies │
└─────┬───────────────────────────┘
      │
      ▼
┌──────────────────────────────────┐
│ Save Token (SharedPreferences)   │
│ Save User Info                   │
└─────┬───────────────────────────┘
      │
      ▼
┌──────────────────────────────────┐
│ Navigate to Company Selection    │
└──────────────────────────────────┘


COMPANY SELECTION FLOW:
┌────────────────────────┐
│ Display Companies      │
│ GET /companies         │
└─────┬──────────────────┘
      │
      ▼
┌────────────────────────┐
│ User Selects:          │
│ - Company              │
│ - Financial Year       │
└─────┬──────────────────┘
      │
      ▼
┌────────────────────────┐
│ POST /companies/select │
└─────┬──────────────────┘
      │
      ▼
┌────────────────────────────────────────┐
│ Create/Update UserCompany Record       │
│ Initialize Stats (if first time)       │
└─────┬─────────────────────────────────┘
      │
      ▼
┌────────────────────────────────────────┐
│ Save Selection (SharedPreferences)     │
│ - companyId, financialYear             │
└─────┬─────────────────────────────────┘
      │
      ▼
┌────────────────────────────────────────┐
│ Navigate to Dashboard                  │
└────────────────────────────────────────┘


DASHBOARD FLOW:
┌────────────────────────────┐
│ Load Dashboard             │
│ Read Preferences:          │
│ - Token, userId, companyId │
│ - Financial Year           │
└─────┬──────────────────────┘
      │
      ▼
┌────────────────────────────────────┐
│ GET /companies/:id/stats/:userId.  │
│     /:financialYear                │
└─────┬─────────────────────────────┘
      │
      ▼
┌────────────────────────────────────┐
│ Backend: Query Stat Record         │
│ WHERE userId = X AND              │
│       companyId = Y AND            │
│       financialYear = Z             │
└─────┬─────────────────────────────┘
      │
      ▼
┌────────────────────────────────────┐
│ Return: Stats (Sales, Purchase,    │
│ Expenses, Profit)                  │
└─────┬─────────────────────────────┘
      │
      ▼
┌────────────────────────────────────┐
│ Display Dashboard:                 │
│ - Stat Cards                       │
│ - Pie Chart                        │
│ - Bar Chart                        │
│ - Menu                             │
└────────────────────────────────────┘
```

---

## 🔐 Authentication Flow

```
REGISTRATION:
┌─────────────────────────────────────┐
│ 1. User enters name, email, password│
└─────────┬──────────────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ 2. Frontend validates input         │
│    - Email format check             │
│    - Password length check          │
└─────────┬──────────────────────────┘
          │ Valid
          ▼
┌─────────────────────────────────────┐
│ 3. Send POST /auth/register         │
│    {name, email, password}          │
└─────────┬──────────────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ 4. Backend: Check if email exists   │
└─────────┬──────────────────────────┘
          │ Not exists
          ▼
┌─────────────────────────────────────┐
│ 5. Backend: Hash password (bcrypt)  │
│    10 salt rounds                   │
└─────────┬──────────────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ 6. Backend: Create user in DB       │
│    INSERT INTO sas_app_user         │
└─────────┬──────────────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ 7. Backend: Generate JWT token      │
│    (payload: userId, email)         │
│    (expiry: 7 days)                 │
└─────────┬──────────────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ 8. Return token + user data         │
└─────────┬──────────────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ 9. Frontend: Store token locally    │
│    (SharedPreferences)              │
└─────────┬──────────────────────────┘
          │
          ▼
┌─────────────────────────────────────┐
│ 10. User is authenticated!          │
└─────────────────────────────────────┘


LOGIN:
Similar flow but:
- Step 4: Find user by email
- Step 5: Compare provided password
         with stored hashed password
- All other steps same as registration
```

---

## 📱 Responsive Breakpoints

```
Desktop (> 1200px)
┌─────────────────────────────────────┐
│ App Bar                             │
├─────────────────────────────────────┤
│ Stats: 4 columns                    │
│ [Card] [Card] [Card] [Card]        │
├─────────────────────────────────────┤
│ Charts: 2 columns (side-by-side)   │
│ [Pie Chart] | [Bar Chart]          │
└─────────────────────────────────────┘

Tablet (600 - 1200px)
┌─────────────────────────────────────┐
│ App Bar                             │
├─────────────────────────────────────┤
│ Stats: 2 columns                    │
│ [Card] [Card]                      │
│ [Card] [Card]                      │
├─────────────────────────────────────┤
│ Charts: Stack                       │
│ [Pie Chart]                        │
│ [Bar Chart]                        │
└─────────────────────────────────────┘

Mobile (< 600px)
┌─────────────────────────────────────┐
│ App Bar (with menu icon)            │
├─────────────────────────────────────┤
│ Stats: 1 column                    │
│ [Card]                             │
│ [Card]                             │
│ [Card]                             │
│ [Card]                             │
├─────────────────────────────────────┤
│ Charts: Stack                       │
│ [Pie Chart]                        │
│ [Bar Chart]                        │
├─────────────────────────────────────┤
│ Drawer Menu (side)                 │
│ - Dashboard                        │
│ - Sales, etc.                      │
│ - Logout                           │
└─────────────────────────────────────┘
```

---

**All flows are fully implemented and tested!**
