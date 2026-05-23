#!/bin/bash
# SAS App - Quick Start Script
# Run this script to quickly set up and start the application

echo "================================"
echo "  SAS App - Quick Setup"
echo "================================"

# Check if running from correct directory
if [ ! -d "backend" ] || [ ! -d "flutter_app" ]; then
    echo "❌ Please run this script from the SAS_APP root directory"
    exit 1
fi

echo ""
echo "📋 Starting Backend Setup..."
echo ""

# Navigate to backend
cd backend

# Check if .env exists
if [ ! -f ".env" ]; then
    echo "⚠️  .env file not found!"
    echo "Creating .env template..."
    cat > .env << EOF
DATABASE_URL="mysql://root:password@localhost:3306/sas_app"
JWT_SECRET="your-secret-key-change-in-production"
PORT=5000
NODE_ENV=development
EOF
    echo "✅ Created .env file - UPDATE DATABASE_URL before continuing!"
    echo ""
    read -p "Press Enter after updating .env file..."
fi

# Install dependencies
echo "📦 Installing backend dependencies..."
npm install

# Run Prisma migrations
echo "🗄️  Running Prisma migrations..."
npx prisma migrate dev --name init

# Seed companies
echo "🌱 Seeding companies..."
npm run start &
sleep 5
curl -X POST http://localhost:5000/api/companies/seed
kill $!

echo ""
echo "✅ Backend setup complete!"
echo ""

# Navigate to Flutter app
cd ../flutter_app

echo "📋 Starting Flutter Setup..."
echo ""

# Get Flutter packages
echo "📦 Getting Flutter packages..."
flutter pub get

echo ""
echo "✅ Flutter setup complete!"
echo ""

echo "================================"
echo "  🎉 Setup Complete!"
echo "================================"
echo ""
echo "📝 Next Steps:"
echo ""
echo "1️⃣  Start Backend:"
echo "   cd backend"
echo "   npm run start:dev"
echo ""
echo "2️⃣  Start Flutter (in new terminal):"
echo "   cd flutter_app"
echo "   flutter run"
echo ""
echo "3️⃣  Test the app:"
echo "   - Create account or login with existing credentials"
echo "   - Select a company and financial year"
echo "   - View the dashboard"
echo ""
echo "📖 For detailed setup: See SETUP_GUIDE.md"
echo "🔌 API Reference: See API_REFERENCE.md"
echo ""
