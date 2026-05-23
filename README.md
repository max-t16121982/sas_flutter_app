# SAS App - Professional Accounting Software 💼📊

A modern, mobile-responsive accounting software built with **Flutter** (frontend) and **NestJS** (backend).

## 🎯 Features

- **User Authentication**: Secure registration and login with JWT tokens
- **Company Management**: Select from multiple companies with financial year support
- **Professional Dashboard**: View financial statistics with charts
- **Responsive Design**: Works perfectly on mobile, tablet, and desktop
- **Real-time Analytics**: Sales, purchases, expenses, and profit tracking
- **Charts & Graphs**: Pie charts and bar charts for data visualization
- **State Management**: Using Riverpod for efficient state handling

## 🏗️ Architecture

```
┌─────────────────┐                    ┌──────────────────┐
│   Flutter App   │  ◄──── HTTP ────► │   NestJS API     │
│  (Responsive)   │   (JSON REST)      │  (JWT Auth)      │
└─────────────────┘                    └──────────────────┘
                                              │
                                              ▼
                                       ┌──────────────────┐
                                       │  MySQL Database  │
                                       │  (with Prisma)   │
                                       └──────────────────┘
```

## 🚀 Quick Start

### Prerequisites
- **Node.js** 18+ and npm
- **Flutter** 3.7+
- **MySQL** 8.0+

### Setup (Choose one)

#### Option 1: Automatic Setup (Recommended)

**On macOS/Linux:**
```bash
chmod +x quick-setup.sh
./quick-setup.sh
```

**On Windows:**
```bash
quick-setup.bat
```

#### Option 2: Manual Setup

1. **Backend Setup**
   ```bash
   cd backend
   npm install
   npx prisma migrate dev --name init
   npm run start:dev
   ```

2. **Frontend Setup** (new terminal)
   ```bash
   cd flutter_app
   flutter pub get
   flutter run
   ```

## 📖 Documentation

- **[SETUP_GUIDE.md](SETUP_GUIDE.md)** - Detailed setup instructions for both frontend and backend
- **[API_REFERENCE.md](API_REFERENCE.md)** - Complete API documentation with cURL examples
- **[IMPLEMENTATION_CHECKLIST.md](IMPLEMENTATION_CHECKLIST.md)** - Feature checklist and verification guide

## 📁 Project Structure

```
SAS_APP/
├── backend/                    # NestJS API Server
│   ├── src/
│   │   ├── app.module.ts      # Main module
│   │   └── modules/
│   │       ├── auth/          # Authentication
│   │       ├── company/       # Company management
│   │       └── stats/         # Statistics
│   ├── prisma/
│   │   └── schema.prisma      # Database schema
│   └── package.json
│
├── flutter_app/               # Flutter Mobile App
│   ├── lib/
│   │   ├── main.dart          # App entry point
│   │   ├── models/            # Data models
│   │   ├── providers/         # State management
│   │   ├── screens/           # Screens
│   │   └── widgets/           # Reusable widgets
│   └── pubspec.yaml
│
├── SETUP_GUIDE.md             # Setup instructions
├── API_REFERENCE.md           # API documentation
├── IMPLEMENTATION_CHECKLIST.md # Feature checklist
├── quick-setup.sh             # Linux/macOS setup script
└── quick-setup.bat            # Windows setup script
```

## 🔌 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login and get JWT token

### Companies
- `GET /api/companies` - Get all companies
- `POST /api/companies/seed` - Initialize companies (run once)
- `POST /api/companies/select` - Select company with financial year
- `GET /api/companies/:id/stats/:userId/:year` - Get company statistics

## 🛠️ Tech Stack

### Backend
- **Framework**: NestJS
- **Database**: MySQL
- **ORM**: Prisma
- **Authentication**: JWT with Passport
- **Validation**: class-validator

### Frontend
- **Framework**: Flutter
- **State Management**: Riverpod
- **HTTP Client**: Dio
- **Charts**: fl_chart
- **Local Storage**: SharedPreferences

## 🎨 UI/UX Highlights

- **Professional Color Scheme**: Dark blue primary (#1e3c72) with complementary blues
- **Responsive Layouts**: Automatically adapts to mobile, tablet, and desktop
- **Smooth Animations**: Professional transitions and interactions
- **Accessible Design**: Proper contrast ratios and readable typography
- **Accounting Software Feel**: Clean, business-oriented interface

## 📊 Responsive Breakpoints

- **Mobile**: < 600px - Single column, stacked layout
- **Tablet**: 600-1200px - 2-column grid, DataTable
- **Desktop**: > 1200px - 4-column grid, side-by-side charts

## 🧪 Testing

### Test Account
Create a new account during signup:
- Email: `test@example.com`
- Password: `password123`

### Test Companies
1. SOFT ACCOUNT SERVICES (TRADERS)
2. SOFT ACCOUNT SYSTEM (TRADERS)
3. THOMAS SOFTWARE SOLUTIONS PVT LTD (TRADERS)

### Test Financial Years
- 2025-2026
- 2026-2027
- 2027-2028

## 🔐 Security Features

- ✅ Password hashing with bcrypt
- ✅ JWT token authentication
- ✅ Input validation and sanitization
- ✅ Unique email constraint
- ✅ CORS protection

## 📱 Platforms Supported

- ✅ Android (5.0+)
- ✅ iOS (11.0+)
- ✅ Web (Chrome, Firefox, Safari)
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🐛 Troubleshooting

### Backend Issues
- **Port already in use**: Change PORT in .env or kill process on port 5000
- **Database connection error**: Verify MySQL is running and DATABASE_URL is correct
- **JWT_SECRET not set**: Add JWT_SECRET to .env file

### Frontend Issues
- **API connection error**: Check if backend is running on port 5000
- **Chart rendering issue**: Run `flutter pub get` to ensure dependencies are installed
- **Login error**: Verify email and password, or create new account

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [NestJS Documentation](https://docs.nestjs.com)
- [Prisma Documentation](https://www.prisma.io/docs)
- [Riverpod Documentation](https://riverpod.dev)

## 🎓 Learning Resources

This project demonstrates:
- Full-stack development with modern frameworks
- RESTful API design
- State management patterns
- Responsive UI design
- Database design and relationships
- Authentication and authorization
- Error handling and validation

## 📝 License

This project is provided as-is for educational and commercial use.

## 👨‍💻 Support

For setup help:
1. Check [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed instructions
2. Review [API_REFERENCE.md](API_REFERENCE.md) for API testing
3. See [IMPLEMENTATION_CHECKLIST.md](IMPLEMENTATION_CHECKLIST.md) for feature verification

---

**Happy Accounting! 🚀💰**

Built with ❤️ using Flutter and NestJS

```json
{
  "name": "Test User",
  "email": "test@example.com",
  "password": "password123"
}
```

## Flutter setup

From `flutter_app/` (first time, if platform folders are missing):

```bash
flutter create . --project-name flutter_app
flutter pub get
flutter run
```

Or run `.\setup.ps1` from the repo root.

## Next features

- Login API and JWT guard
- Business creation API
- Business type selection, dashboard, customers, products, invoices
