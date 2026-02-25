# 🏃‍♂️ Step2Win - Walk, Earn, Win!

A gamified fitness application that rewards you for walking. Track your steps in real-time with GPS, capture territories as you explore, earn points, and redeem them for fitness products. Get healthier while having fun!

[![Flutter](https://img.shields.io/badge/Flutter-3.38.3-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.10.1-blue.svg)](https://dart.dev/)
[![Node.js](https://img.shields.io/badge/Node.js-18+-green.svg)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express-4.x-lightgrey.svg)](https://expressjs.com/)
[![MongoDB](https://img.shields.io/badge/MongoDB-6.0+-brightgreen.svg)](https://www.mongodb.com/)

---

## 📑 Table of Contents

- [✨ Features](#-features)
- [🎮 How It Works](#-how-it-works)
- [🚀 Quick Start](#-quick-start)
- [📱 Screens Overview](#-screens-overview)
- [🏗️ Architecture](#️-architecture)
- [🔧 Installation](#-installation)
- [🌐 Backend Setup](#-backend-setup)
- [📦 Dependencies](#-dependencies)
- [🐛 Troubleshooting](#-troubleshooting)
- [🤝 Contributing](#-contributing)

---

## ✨ Features

### 🚶 Real-Time Walking & Fitness Tracking
- **Live GPS Tracking** - Track your walking sessions with real-time GPS coordinates
- **Distance Calculation** - Accurate distance measurement in kilometers
- **Step Counter** - Real step counting using device's built-in pedometer
- **Speed Tracking** - Monitor your walking speed in real-time
- **Session Duration** - Track how long you've been walking
- **Virtual Walking Mode** - Test features without GPS for development

### 🗺️ Territory System
- **Territory Capture** - Claim territories by walking in different areas
- **Territory Status Dashboard** - See captured territories count
- **Area Calculation** - View total area captured in square kilometers
- **Territory Ranking** - Compare your territory with other players
- **Expand Territory** - Navigate to map to grow your empire

### 🎯 Points & Rewards System
- **Earn Points by Walking** - Get 10 points per kilometer walked
- **Level Up System** - Progress through levels as you earn points
- **Daily Streak** - Maintain consecutive active days for bonus rewards
- **Achievement Tracking** - Monitor your total distance and sessions

### 🛡️ Shield Protection System
- **1-Hour Shield** - Get protected after completing a walking session
- **Live Timer** - See remaining shield time in real-time
- **Visual Indicator** - Blue shield icon shows active protection status
- **Strategic Gameplay** - Plan your walks to maximize shield coverage

### 🛒 Fitness Product Shop
Redeem your hard-earned points for real fitness products:

**Nutrition & Hydration:**
- Water Bottle (350 pts) - Premium insulated bottle
- Protein Shaker (300 pts) - Leak-proof shaker bottle

**Exercise Equipment:**
- Yoga Mat (550 pts) - Non-slip exercise mat
- Resistance Bands (400 pts) - Strength training set
- Jump Rope (250 pts) - Adjustable training rope

**Wearables & Tech:**
- Fitness Band (950 pts) - Track your activity
- Sports Earbuds (850 pts) - Wireless workout earbuds

**Tracking Tools:**
- Calorie Tracker (450 pts) - Track calories burned

### 👥 Social Features
- **Friends System** - Connect with other fitness enthusiasts
- **Friend Requests** - Send and accept friend requests
- **Activity Feed** - See your friends' walking achievements
- **Leaderboards** - Compete with friends on distance and points

### 📊 Statistics & Analytics
- **Total Distance Walked** - Lifetime distance tracking
- **Walking Sessions** - Count of completed walks
- **Points Balance** - Current points available
- **Current Level** - Your fitness level based on activity
- **Daily Challenges** - Complete daily goals for bonus points
- **Streak Counter** - Track consecutive active days

### 🔔 Notifications
- **Walking Milestones** - Get notified when you hit distance goals
- **Points Earned** - Celebration notifications for points gained
- **Daily Reminders** - Stay motivated with daily walk reminders
- **Shield Expiry Alerts** - Know when your protection is ending

### 👤 User Profile
- **Personal Stats Dashboard** - View all your achievements
- **Edit Profile** - Update username and profile information
- **Achievement Badges** - Display your fitness accomplishments
- **Walking History** - Review past walking sessions

---

## 🎮 How It Works

### 1. **Start Walking**
- Open the app and tap on the Map screen
- Press "Start Walking" to begin GPS tracking
- Your real-time location is tracked continuously
- Distance, speed, and steps are calculated automatically

### 2. **Earn Points**
- Walk to earn points: **10 points per kilometer**
- Points accumulate during your walking session
- Complete the walk to save your progress
- Get a 1-hour shield after completing a session

### 3. **Capture Territory**
- As you walk, you capture territory in different areas
- Territory size is calculated based on your walking paths
- View captured territories on the map
- Compete with others to expand your territory

### 4. **Level Up**
- Earn points to increase your level
- Higher levels unlock new features and rewards
- Track your progress on the home screen
- Maintain daily streaks for bonus points

### 5. **Redeem Rewards**
- Visit the Shop screen
- Browse fitness products
- Purchase items using your earned points
- Get real fitness products delivered (future feature)

### 6. **Compete with Friends**
- Add friends through the Friends screen
- View their walking statistics
- Compete on leaderboards
- Challenge friends to beat your distance

---

## 📱 Screens Overview

### 🏠 Home Screen
Your personal fitness dashboard featuring:
- **Hero Header** - Welcome message with username
- **Points, Level & Streak Display** - Key stats at a glance
- **Daily Challenge Section** - Complete daily walking goals
- **Stats Cards** - Total distance and sessions
- **Territory Status** - Captured territories overview
- **Quick Actions** - Fast access to start walking and shop
- **Recent Activity** - View your latest achievements

### 🗺️ Map Screen
Real-time GPS tracking interface:
- **Interactive Map** - See your current location
- **Walking Controls** - Start/Stop walking sessions
- **Live Stats** - Distance, time, speed, and steps
- **Territory Visualization** - View captured areas
- **GPS Accuracy Indicator** - Check GPS signal strength

### 🛒 Shop Screen
Fitness product marketplace:
- **Points Balance Display** - See available points at the top
- **Product Grid** - Browse fitness items (2 columns)
- **Product Cards** - Each showing icon, name, description, and cost
- **Purchase Dialog** - Confirm before buying
- **Success Notifications** - Purchase confirmation messages

### 👥 Friends Screen
Social networking hub:
- **Friends List** - View all your connections
- **Add Friends** - Send friend requests
- **Friend Requests** - Accept/decline incoming requests
- **Activity Feed** - See friends' recent walks
- **Leaderboard** - Rankings by distance and points

### 👤 Profile Screen
Personal account management:
- **User Information** - Username, email, join date
- **Statistics Overview** - All-time stats
- **Achievement Display** - Earned badges
- **Settings** - App preferences
- **Logout Option** - Sign out of account

---

## 🏗️ Architecture

### Frontend (Flutter/Dart)
```
lib/
├── main.dart                    # App entry point
├── config/                      # Configuration files
├── models/                      # Data models
│   ├── user_model.dart         # User data structure
│   ├── product_model.dart      # Product data structure
│   └── walking_session.dart    # Walking session model
├── providers/                   # State management
│   ├── user_provider.dart      # User state
│   └── virtual_walking_provider.dart  # Walking state
├── screens/                     # UI screens
│   ├── home_screen.dart        # Home dashboard
│   ├── map_screen.dart         # GPS tracking map
│   ├── shop_screen.dart        # Product shop
│   ├── friends_screen.dart     # Social features
│   ├── profile_screen.dart     # User profile
│   ├── login_screen.dart       # Authentication
│   └── main_screen.dart        # Navigation wrapper
├── services/                    # Business logic
│   ├── auth_service.dart       # Authentication
│   ├── notification_service.dart  # Push notifications
│   └── api_service.dart        # Backend communication
└── widgets/                     # Reusable components
    └── shield_timer_widget.dart  # Shield status display
```

### Backend (Node.js/Express)
```
backend/
├── server.js                    # Server entry point
├── controllers/                 # Request handlers
│   ├── authController.js       # Authentication logic
│   ├── userController.js       # User operations
│   ├── sessionController.js    # Walking sessions
│   ├── territoryController.js  # Territory management
│   └── productController.js    # Shop products
├── models/                      # Database schemas
│   ├── User.js                 # User schema
│   ├── WalkingSession.js       # Session schema
│   ├── Territory.js            # Territory schema
│   └── Product.js              # Product schema
├── routes/                      # API routes
│   ├── auth.js                 # Auth endpoints
│   ├── users.js                # User endpoints
│   ├── sessions.js             # Session endpoints
│   ├── territories.js          # Territory endpoints
│   └── products.js             # Product endpoints
└── middleware/
    └── auth.js                  # JWT authentication
```

### State Management
- **Provider Pattern** - Used for global state management
- **UserProvider** - Manages user data and authentication state
- **VirtualWalkingProvider** - Handles walking session state
- **Real-time Updates** - Automatic UI updates on state changes

### Database (MongoDB)
Collections:
- **users** - User accounts and profiles
- **walking_sessions** - Completed walking sessions
- **territories** - Captured territory data
- **products** - Shop product catalog
- **friendships** - Friend relationships

---

## 🔧 Installation

### Prerequisites
- Flutter SDK (3.38.3 or higher)
- Dart SDK (3.10.1 or higher)
- Node.js (16.x or higher)
- MongoDB (local or Atlas)
- Android Studio / Xcode (for mobile development)
- Git

### Step 1: Clone Repository
```bash
git clone <repository-url>
cd Step2Win
```

### Step 2: Install Flutter Dependencies
```bash
flutter pub get
```

### Step 3: Install Backend Dependencies
```bash
cd backend
npm install
```

**Verify installation:**
```bash
npm list
# Should show all dependencies installed successfully
```

### Step 4: Setup MongoDB

**For Local MongoDB:**
```bash
# Windows - MongoDB should auto-start as service after installation
# Verify it's running:
mongosh

# macOS
brew services start mongodb-community

# Linux
sudo systemctl start mongodb
sudo systemctl enable mongodb  # Auto-start on boot
```

**For MongoDB Atlas (Cloud):**
- Follow instructions in [Backend Setup & API](#-backend-setup--api) section above

### Step 5: Configure Environment Variables

Create `backend/.env`:
```bash
# Windows
cd backend
copy .env.example .env

# macOS/Linux  
cd backend
cp .env.example .env
```

Edit `backend/.env`:
```env
PORT=3000
MONGODB_URI=mongodb://localhost:27017/step2win
JWT_SECRET=change_this_to_a_random_64_character_string_for_production_use
JWT_EXPIRE=7d
NODE_ENV=development
```

**Important Security Notes:**
- Generate a strong JWT secret (at least 64 characters)
- Never commit `.env` to version control
- Use different secrets for development/production

### Step 6: Initialize Database (Optional)

```bash
cd backend
node scripts/seed.js  # If you have seed data
```

Or populate via API after starting server.

### Step 7: Start Backend Server

**Development mode (with auto-reload):**
```bash
cd backend
npm run dev
```

**Production mode:**
```bash
cd backend
npm start
```

Backend will run on `http://localhost:3000`

**Verify backend is running:**
```bash
curl http://localhost:3000/api/health
```

### Step 8: Update API Base URL

Edit `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'http://localhost:3000/api';
// For Android Emulator: http://10.0.2.2:3000/api
// For iOS Simulator: http://localhost:3000/api
// For Physical Device: http://YOUR_LOCAL_IP:3000/api
```

### Step 8: Run Flutter App
```bash
# For Android
flutter run

# For iOS
flutter run -d ios

# For specific device
flutter devices  # List available devices
flutter run -d <device-id>
```

---

## 🌐 Backend Setup & API

### Backend Features
- ✅ JWT authentication with secure token-based auth
- ✅ Territory management (CRUD operations)
- ✅ Real-time walking session tracking
- ✅ Points system (10 points per km)
- ✅ Rewards marketplace with fitness products
- ✅ Leaderboard system for competition
- ✅ User profiles & comprehensive statistics
- ✅ RESTful API architecture

### Backend Tech Stack
- **Runtime:** Node.js 18+
- **Framework:** Express.js 4.x
- **Database:** MongoDB 6.0+ with Mongoose ODM
- **Authentication:** JWT (JSON Web Tokens)
- **Security:** bcryptjs for password hashing
- **CORS:** Cross-origin resource sharing enabled
- **Validation:** express-validator

### MongoDB Setup Options

**Option 1: Local MongoDB (Recommended for Development)**
```bash
# Windows - Download and install from:
# https://www.mongodb.com/try/download/community
# MongoDB starts automatically as a service

# macOS
brew install mongodb-community
brew services start mongodb-community

# Ubuntu
sudo apt-get install mongodb
sudo systemctl start mongodb

# Verify MongoDB is running
mongosh
```

**Option 2: MongoDB Atlas (Cloud - Recommended for Production)**
1. Create free account at [mongodb.com/atlas](https://www.mongodb.com/atlas)
2. Create a new cluster (M0 free tier available)
3. Create database user with password
4. Whitelist your IP address (or 0.0.0.0/0 for development)
5. Get connection string (click "Connect" > "Connect your application")
6. Update `MONGODB_URI` in `backend/.env`

Example Atlas URI:
```
mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/territory_capture?retryWrites=true&w=majority
```

### Environment Configuration

Create `backend/.env` file:
```env
# Server Configuration
PORT=3000
NODE_ENV=development

# Database Connection
MONGODB_URI=mongodb://localhost:27017/territory_capture

# JWT Configuration
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production_64_chars_minimum
JWT_EXPIRE=7d

# Optional: CORS Settings
CORS_ORIGIN=*
```

**Security Note:** Always change `JWT_SECRET` to a strong random string in production!

### API Endpoints Documentation

#### 🔐 Authentication Endpoints

**Register New User**
```http
POST /api/auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123",
  "username": "john_doe"
}
```
**Response:**
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIs...",
  "user": {
    "id": "65a1b2c3d4e5f6g7h8i9j0",
    "email": "user@example.com",
    "username": "john_doe",
    "totalPoints": 0,
    "totalDistance": 0,
    "level": 1
  }
}
```

**Login User**
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123"
}
```

**Get Current User**
```http
GET /api/auth/me
Authorization: Bearer {token}
```

#### 👤 User Endpoints

**Get User Profile**
```http
GET /api/users/profile
Authorization: Bearer {token}
```

**Update User Profile**
```http
PUT /api/users/profile
Authorization: Bearer {token}
Content-Type: application/json

{
  "username": "new_username"
}
```

**Get Leaderboard**
```http
GET /api/users/leaderboard?limit=10&sortBy=totalPoints
Authorization: Bearer {token}
```

#### 🚶 Walking Session Endpoints

**Start Walking Session**
```http
POST /api/sessions
Authorization: Bearer {token}
```

**Get Active Session**
```http
GET /api/sessions/active
Authorization: Bearer {token}
```

**Update Session (Track Progress)**
```http
PUT /api/sessions/:id
Authorization: Bearer {token}
Content-Type: application/json

{
  "distance": 5.2,
  "pathCoordinates": [
    {"lat": 37.7749, "lng": -122.4194},
    {"lat": 37.7750, "lng": -122.4195}
  ],
  "territoriesCaptured": ["territoryId1", "territoryId2"]
}
```

**End Walking Session**
```http
POST /api/sessions/:id/end
Authorization: Bearer {token}
```

**Get User's Walking Sessions**
```http
GET /api/sessions
Authorization: Bearer {token}
```

**Get Session Details**
```http
GET /api/sessions/:id
Authorization: Bearer {token}
```

#### 🗺️ Territory Endpoints

**Get All Territories**
```http
GET /api/territories
Authorization: Bearer {token}
```

**Get Nearby Territories**
```http
GET /api/territories/nearby?lat=37.7749&lng=-122.4194&radius=5000
Authorization: Bearer {token}
```

**Create New Territory**
```http
POST /api/territories
Authorization: Bearer {token}
Content-Type: application/json

{
  "centerLat": 37.7749,
  "centerLng": -122.4194,
  "radius": 100,
  "boundaryPoints": [
    {"lat": 37.7749, "lng": -122.4194},
    {"lat": 37.7750, "lng": -122.4195}
  ],
  "pointsEarned": 50,
  "color": "#6C5CE7",
  "name": "Downtown Territory"
}
```

**Get User's Territories**
```http
GET /api/territories/user/:userId
Authorization: Bearer {token}
```

#### 🛒 Product Endpoints

**Get All Products**
```http
GET /api/products
```

**Get Product by ID**
```http
GET /api/products/:id
```

**Purchase Product**
```http
POST /api/products/purchase
Authorization: Bearer {token}
Content-Type: application/json

{
  "productId": "65a1b2c3d4e5f6g7h8i9j0",
  "quantity": 1
}
```

**Create Product (Admin)**
```http
POST /api/products
Authorization: Bearer {token}
Content-Type: application/json

{
  "name": "Fitness Tracker",
  "description": "Track your workouts",
  "pointsCost": 500,
  "category": "fitness",
  "stock": 100,
  "imageUrl": "https://example.com/image.jpg"
}
```

### Database Models & Schemas

#### User Schema
```javascript
{
  email: String (unique, required, lowercase),
  password: String (hashed with bcrypt, required),
  username: String (unique, required, 3-30 chars),
  totalPoints: Number (default: 0),
  totalDistance: Number (default: 0, in km),
  totalTerritories: Number (default: 0),
  level: Number (default: 1),
  currentStreak: Number (default: 0),
  shieldExpiresAt: Date (nullable),
  joinDate: Date (default: now),
  lastActive: Date (default: now),
  friends: [ObjectId] (ref: User),
  achievements: [String]
}
```

#### Territory Schema
```javascript
{
  owner: ObjectId (ref: User, required),
  centerLat: Number (required),
  centerLng: Number (required),
  radius: Number (in meters, required),
  boundaryPoints: [{ lat: Number, lng: Number }],
  capturedAt: Date (default: now),
  pointsEarned: Number (default: 0),
  isActive: Boolean (default: true),
  color: String (hex color),
  name: String,
  areaSqKm: Number
}
```

#### Walking Session Schema
```javascript
{
  user: ObjectId (ref: User, required),
  startTime: Date (required),
  endTime: Date (nullable),
  distance: Number (in km, default: 0),
  steps: Number (default: 0),
  pointsEarned: Number (default: 0),
  pathCoordinates: [{ lat: Number, lng: Number, timestamp: Date }],
  territoriesCaptured: [ObjectId] (ref: Territory),
  isActive: Boolean (default: true),
  duration: Number (in seconds),
  averageSpeed: Number (km/h)
}
```

#### Product Schema
```javascript
{
  name: String (required),
  description: String,
  pointsCost: Number (required, min: 0),
  category: String (enum: ['fitness', 'nutrition', 'wearable']),
  stock: Number (default: 0),
  imageUrl: String,
  isAvailable: Boolean (default: true),
  createdAt: Date (default: now),
  updatedAt: Date
}
```

### Testing the API

**Using curl:**
```bash
# Register
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123","username":"testuser"}'

# Login
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123"}'

# Get profile (replace TOKEN with actual token)
curl http://localhost:3000/api/auth/me \
  -H "Authorization: Bearer TOKEN"
```

**Using Postman/Thunder Client:**
1. Import endpoints or create requests manually
2. Set `Content-Type: application/json` for POST/PUT requests
3. Add `Authorization: Bearer {token}` header for protected routes
4. Test all endpoints systematically

### Health Check
```bash
# Check if backend is running
curl http://localhost:3000/api/health
```

**Expected Response:**
```json
{
  "status": "ok",
  "message": "Territory Capture API is running",
  "timestamp": "2026-02-25T10:30:00.000Z"
}
```

---

## 📦 Dependencies

### Flutter Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  provider: ^6.1.1
  
  # HTTP & API Communication
  http: ^1.1.2
  
  # Location & GPS Services
  geolocator: ^10.1.0
  location: ^5.0.3
  latlong2: ^0.9.0  # For LatLng coordinates
  
  # Maps
  flutter_map: ^6.0.0  # Open source map widget
  
  # Step Counter & Pedometer
  pedometer: ^4.0.1
  
  # Local Storage & Persistence
  shared_preferences: ^2.2.2
  
  # Notifications
  flutter_local_notifications: ^16.3.0
  
  # UI Components & Utilities
  intl: ^0.18.1  # Date formatting and internationalization
  cupertino_icons: ^1.0.6
  
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

### Backend Dependencies
```json
{
  "name": "step2win-backend",
  "version": "1.0.0",
  "dependencies": {
    "express": "^4.18.2",
    "mongoose": "^8.0.3",
    "jsonwebtoken": "^9.0.2",
    "bcryptjs": "^2.4.3",
    "dotenv": "^16.3.1",
    "cors": "^2.8.5",
    "body-parser": "^1.20.2",
    "express-validator": "^7.0.1"
  },
  "devDependencies": {
    "nodemon": "^3.0.2"
  },
  "scripts": {
    "start": "node server.js",
    "dev": "nodemon server.js"
  }
}
```

**Key Package Descriptions:**

**Frontend:**
- `geolocator` - GPS location tracking and permissions
- `flutter_map` - Interactive map display with OpenStreetMap
- `pedometer` - Access device step counter sensor
- `provider` - State management across app
- `flutter_local_notifications` - Local push notifications

**Backend:**
- `express` - Fast web framework for Node.js
- `mongoose` - MongoDB object modeling (ODM)
- `jsonwebtoken` - JWT authentication
- `bcryptjs` - Password hashing
- `express-validator` - Request validation middleware
- `nodemon` - Auto-restart server on file changes (dev only)

---

## 🐛 Troubleshooting

### Frontend Issues

#### GPS Not Working
**Problem:** GPS location not updating in real-time

**Solutions:**
1. Check location permissions in device settings
2. Enable "High Accuracy" mode in device location settings
3. Go outdoors for better GPS signal (buildings block GPS)
4. Restart the app to reconnect to location services
5. Check if `geolocator` permissions are granted in app

**Android Permissions (AndroidManifest.xml):**
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
```

**iOS Permissions (Info.plist):**
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to track walking sessions</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>We need your location to track walking in background</string>
```

#### Step Counter Not Working
**Problem:** Steps not being counted

**Solutions:**
1. Check if device has a step sensor/accelerometer (not all devices support it)
2. Grant "Activity Recognition" permission on Android 10+
3. Keep app running in background or foreground
4. Some devices require motion/fitness permissions

**Android Permission:**
```xml
<uses-permission android:name="android.permission.ACTIVITY_RECOGNITION" />
```

#### Map Not Loading
**Problem:** Map tiles not appearing

**Solutions:**
1. Check internet connection
2. Verify OpenStreetMap tile server is accessible
3. Check for console errors in debug mode
4. Try clearing app cache
5. Ensure `flutter_map` package is properly installed

### Backend Issues

#### Port Already in Use
**Problem:** `Error: listen EADDRINUSE: address already in use :::3000`

**Solutions:**

**Windows:**
```bash
# Find process using port 3000
netstat -ano | findstr :3000

# Kill the process (replace PID with actual number)
taskkill /PID <PID> /F

# Or change port in .env file
PORT=3001
```

**macOS/Linux:**
```bash
# Find and kill process
lsof -ti:3000 | xargs kill -9

# Or change port
echo "PORT=3001" >> .env
```

#### MongoDB Connection Failed
**Problem:** `MongooseServerSelectionError: connect ECONNREFUSED`

**Solutions:**
1. **Check if MongoDB is running:**
   ```bash
   # Windows
   net start MongoDB
   
   # macOS
   brew services start mongodb-community
   
   # Linux
   sudo systemctl start mongodb
   ```

2. **Verify connection string in `.env`:**
   ```env
   # Local MongoDB
   MONGODB_URI=mongodb://localhost:27017/step2win
   
   # MongoDB Atlas
   MONGODB_URI=mongodb+srv://user:pass@cluster.mongodb.net/step2win
   ```

3. **Test MongoDB connection:**
   ```bash
   mongosh
   # or
   mongosh "mongodb://localhost:27017"
   ```

4. **Check MongoDB logs:**
   ```bash
   # Windows: C:\Program Files\MongoDB\Server\6.0\log\mongod.log
   # macOS: /usr/local/var/log/mongodb/mongo.log
   # Linux: /var/log/mongodb/mongod.log
   ```

#### Backend Connection Failed from App
**Problem:** App can't connect to backend API

**Solutions:**
1. **Verify backend is running:**
   ```bash
   curl http://localhost:3000/api/health
   ```

2. **Use correct IP for your platform:**
   
   **Android Emulator:**
   ```dart
   static const String baseUrl = 'http://10.0.2.2:3000/api';
   ```
   
   **iOS Simulator:**
   ```dart
   static const String baseUrl = 'http://localhost:3000/api';
   ```
   
   **Physical Device (same WiFi):**
   ```dart
   static const String baseUrl = 'http://YOUR_COMPUTER_IP:3000/api';
   ```

3. **Find your local IP address:**
   ```bash
   # Windows
   ipconfig
   # Look for IPv4 Address under WiFi adapter
   
   # macOS
   ifconfig | grep inet
   
   # Linux
   ip addr show
   ```

4. **Check firewall settings:**
   - Windows: Allow Node.js through Windows Firewall
   - macOS: System Preferences > Security > Firewall
   - Create exception for port 3000

5. **Test from browser on device:**
   - Open browser on phone
   - Navigate to `http://YOUR_IP:3000/api/health`
   - Should see JSON response

#### JWT Token Invalid
**Problem:** `401 Unauthorized` or `Invalid token` errors

**Solutions:**
1. **Check JWT_SECRET matches** between token creation and verification
2. **Token expired** - Login again to get new token
3. **Check Authorization header format:**
   ```
   Authorization: Bearer eyJhbGciOiJIUzI1NiIs...
   ```
4. **Verify token hasn't been tampered with**
5. **Check JWT expiration** in `.env` file

#### CORS Errors
**Problem:** Browser console shows CORS policy errors

**Solutions:**
1. **Enable CORS in backend** (`server.js`):
   ```javascript
   const cors = require('cors');
   app.use(cors({
     origin: '*', // or specify your frontend URL
     credentials: true
   }));
   ```

2. **Add CORS headers:**
   ```javascript
   app.use((req, res, next) => {
     res.header('Access-Control-Allow-Origin', '*');
     res.header('Access-Control-Allow-Headers', 'Origin, X-Requested-With, Content-Type, Accept, Authorization');
     next();
   });
   ```

### General Issues

#### Points Not Saving
**Problem:** Points earned but not saved to database

**Solutions:**
1. Complete the walking session properly (tap "Stop Walking")
2. Check internet connection
3. Verify backend is running and accessible
4. Check MongoDB connection
5. Look at backend console logs for errors
6. Check walking session document in database:
   ```bash
   mongosh
   use step2win
   db.walking_sessions.find().sort({createdAt: -1}).limit(1)
   ```

#### Shield Timer Not Showing
**Problem:** Shield timer not visible after completing walk

**Solutions:**
1. Complete a walking session successfully
2. Check `shieldExpiresAt` field in user document
3. Ensure shield duration is set (default: 1 hour)
4. Restart the app to refresh state
5. Check user provider is updating correctly

#### Build Errors
**Problem:** Flutter build fails

**Solutions:**
```bash
# Clean build cache
flutter clean

# Get dependencies again
flutter pub get

# Rebuild
flutter run

# If still failing, check specific error and solve dependencies
flutter doctor
```

### Debugging Tips

**Enable Verbose Logging:**

**Flutter:**
```bash
flutter run -v  # Verbose output
flutter logs    # View device logs
```

**Backend:**
```javascript
// In server.js, add detailed logging
app.use((req, res, next) => {
  console.log(`${req.method} ${req.path}`, req.body);
  next();
});
```

**Check Database Content:**
```bash
mongosh
use step2win

# View users
db.users.find().pretty()

# View sessions
db.walking_sessions.find().sort({createdAt: -1}).limit(5).pretty()

# View territories
db.territories.find().pretty()

# Count documents
db.users.countDocuments()
```

**Test API with curl:**
```bash
# Health check
curl http://localhost:3000/api/health

# Register user
curl -X POST http://localhost:3000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123","username":"testuser"}'

# Login
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"test123"}'
```

---

## 🚀 Development Guide

### Running in Development Mode

**Hot Reload:**
- Press `r` in terminal for hot reload
- Press `R` for hot restart
- Press `Ctrl+S` to save and auto-reload

**Debug Mode:**
```bash
flutter run --debug
```

**Profile Mode:**
```bash
flutter run --profile
```

**Release Mode:**
```bash
flutter run --release
```

### Testing

**Run All Tests:**
```bash
flutter test
```

**Run Specific Test:**
```bash
flutter test test/widget_test.dart
```

**Backend Tests:**
```bash
cd backend
npm test
```

### Building for Production

**Android APK:**
```bash
flutter build apk --release
```

**Android App Bundle:**
```bash
flutter build appbundle --release
```

**iOS:**
```bash
flutter build ios --release
```

---

## 🗄️ Database Management

### View Database Content

**Using MongoDB Shell (mongosh):**
```bash
# Connect to MongoDB
mongosh

# Switch to database
use step2win

# View all collections
show collections

# Query users
db.users.find().pretty()
db.users.find({email: "user@example.com"})
db.users.countDocuments()

# Query walking sessions
db.walking_sessions.find().sort({startTime: -1}).limit(10).pretty()
db.walking_sessions.countDocuments()

# Query territories
db.territories.find().pretty()
db.territories.countDocuments({owner: ObjectId("...")})

# View products
db.products.find().pretty()

# Aggregate stats
db.walking_sessions.aggregate([
  { $group: { _id: null, totalDistance: { $sum: "$distance" } } }
])
```

**Using MongoDB Compass (GUI):**
1. Download from [mongodb.com/products/compass](https://www.mongodb.com/products/compass)
2. Connect with connection string
3. Browse collections visually
4. Run queries with GUI
5. Export data to JSON/CSV

### Backup Database

```bash
# Backup entire database
mongodump --db step2win --out ./backup

# Backup specific collection
mongodump --db step2win --collection users --out ./backup

# Restore database
mongorestore --db step2win ./backup/step2win
```

### Clean/Reset Database

```bash
mongosh
use step2win

# Drop entire database (CAUTION: Irreversible!)
db.dropDatabase()

# Drop specific collection
db.users.drop()
db.walking_sessions.drop()

# Delete all documents but keep collection
db.users.deleteMany({})
```

### Database Indexes

Create indexes for better query performance:
```javascript
// In backend, add to model definitions or run in mongosh

// User indexes
db.users.createIndex({ email: 1 }, { unique: true })
db.users.createIndex({ username: 1 }, { unique: true })
db.users.createIndex({ totalPoints: -1 })

// Walking session indexes
db.walking_sessions.createIndex({ user: 1, startTime: -1 })
db.walking_sessions.createIndex({ isActive: 1 })

// Territory indexes
db.territories.createIndex({ owner: 1 })
db.territories.createIndex({
  "centerLat": 1,
  "centerLng": 1
})
```

---

## 🚀 Deployment

### Deploy Backend

#### Option 1: Heroku
```bash
# Install Heroku CLI
# https://devcenter.heroku.com/articles/heroku-cli

# Login to Heroku
heroku login

# Create new app
cd backend
heroku create step2win-api

# Set environment variables
heroku config:set JWT_SECRET=your_production_secret
heroku config:set MONGODB_URI=your_atlas_uri
heroku config:set NODE_ENV=production

# Deploy
git push heroku main

# Open app
heroku open
```

#### Option 2: Railway.app
1. Go to [railway.app](https://railway.app)
2. Connect GitHub repository
3. Select backend folder
4. Add environment variables
5. Deploy automatically on push

#### Option 3: DigitalOcean/AWS/Azure
1. Create a VM or use App Service
2. Install Node.js and MongoDB
3. Clone repository
4. Set up PM2 for process management:
   ```bash
   npm install -g pm2
   cd backend
   pm2 start server.js --name step2win-api
   pm2 startup
   pm2 save
   ```
5. Set up Nginx as reverse proxy
6. Configure SSL with Let's Encrypt

### Deploy Flutter App

#### Android (Google Play Store)

1. **Prepare Release Build:**
   ```bash
   # Generate keystore
   keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA \
     -keysize 2048 -validity 10000 -alias upload
   
   # Configure signing in android/app/build.gradle
   ```

2. **Build App Bundle:**
   ```bash
   flutter build appbundle --release
   ```

3. **Upload to Play Console:**
   - Go to [play.google.com/console](https://play.google.com/console)
   - Create new application
   - Upload AAB file from `build/app/outputs/bundle/release/`
   - Fill in store listing details
   - Submit for review

#### iOS (Apple App Store)

1. **Configure Xcode:**
   ```bash
   open ios/Runner.xcworkspace
   ```
   - Set bundle identifier
   - Configure signing & capabilities
   - Add App Icon

2. **Build Archive:**
   ```bash
   flutter build ios --release
   ```

3. **Upload to App Store Connect:**
   - Open Xcode
   - Product > Archive
   - Distribute App
   - Upload to App Store Connect
   - Submit for review

### Environment-Specific Configuration

**Development:**
```dart
// lib/config/environment.dart
class Environment {
  static const String apiBaseUrl = 'http://10.0.2.2:3000/api';
  static const bool enableLogging = true;
}
```

**Production:**
```dart
// lib/config/environment.dart
class Environment {
  static const String apiBaseUrl = 'https://api.step2win.com/api';
  static const bool enableLogging = false;
}
```

**Build flavors (advanced):**
```bash
# Create different flavors for dev/staging/prod
flutter run --flavor dev
flutter run --flavor prod
flutter build appbundle --release --flavor prod
```

---

## 🔐 Security Best Practices

### Backend Security

1. **Environment Variables:**
   - Never commit `.env` to version control
   - Use strong, random JWT secrets (64+ characters)
   - Rotate secrets periodically

2. **Password Security:**
   - Use bcrypt with salt rounds ≥ 10
   - Enforce strong password policies
   - Implement rate limiting on login attempts

3. **API Security:**
   - Validate all inputs with express-validator
   - Sanitize user data to prevent XSS
   - Use HTTPS in production
   - Implement rate limiting (express-rate-limit)
   - Add helmet.js for security headers

4. **Database Security:**
   - Use MongoDB user authentication
   - Whitelist IP addresses in MongoDB Atlas
   - Regular backups
   - Encrypt sensitive data at rest

### Frontend Security

1. **Token Storage:**
   - Store JWT securely in SharedPreferences
   - Never log tokens in production
   - Clear tokens on logout

2. **API Communication:**
   - Always use HTTPS in production
   - Validate SSL certificates
   - Don't hardcode API keys

3. **User Data:**
   - Encrypt sensitive local data
   - Clear cache on logout
   - Implement biometric authentication (optional)

---

## 🔄 Development Workflow

### Recommended Workflow

1. **Start MongoDB** (if not auto-started)
2. **Start Backend in dev mode:**
   ```bash
   cd backend
   npm run dev  # Uses nodemon for auto-reload
   ```
3. **Test API endpoints** with Postman/Thunder Client
4. **Update Flutter dependencies:**
   ```bash
   flutter pub get
   ```
5. **Run Flutter app:**
   ```bash
   flutter run
   # or with hot reload
   flutter run --hot
   ```
6. **Test features** in app
7. **Commit changes:**
   ```bash
   git add .
   git commit -m "Add feature: description"
   git push
   ```

### Git Branches

```bash
# Feature development
git checkout -b feature/territory-battles
# Work on feature
git commit -m "Implement territory battles"
git push origin feature/territory-battles
# Create pull request

# Bug fixes
git checkout -b fix/map-rendering-issue
# Fix bug
git commit -m "Fix map rendering on Android"
git push origin fix/map-rendering-issue
```

### Code Quality

**Linting:**
```bash
# Flutter
flutter analyze

# Fix formatting
flutter format lib/

# Backend
npm run lint  # If ESLint configured
```

**Testing:**
```bash
# Flutter unit tests
flutter test

# Flutter integration tests
flutter test integration_test/

# Backend tests (if configured)
cd backend
npm test
```

---

## 🎨 Customization

### Theme Colors
Edit colors in `lib/main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF6C5CE7), // Primary color
  brightness: Brightness.light,
),
```

### Points Per Kilometer
Edit in walking provider:
```dart
// Default: 10 points per km
final int pointsPerKm = 10;
```

### Shield Duration
Edit in user model:
```dart
// Default: 1 hour
final Duration shieldDuration = Duration(hours: 1);
```

### Shop Products
Edit products in `lib/screens/shop_screen.dart` or manage via backend API.

---

## 📊 Recent Updates & Features

### Latest Features Added:
1. **Fitness-Focused Shop** - Removed game items, added fitness products like water bottles, yoga mats, resistance bands, etc.
2. **Territory Status Dashboard** - Added territory overview on home screen showing captured territories and area
3. **Enhanced Home Screen** - Reorganized with better quick actions and stats display
4. **Shield System** - Real-time countdown timer for 1-hour protection
5. **Daily Challenges** - Track progress towards daily walking goals

### What's Next:
- Real product delivery integration
- More social features (challenges, groups)
- Advanced territory mechanics
- Fitness insights and analytics
- Weekly/monthly leaderboards

---

## 📄 License

This project is licensed under the MIT License.

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### How to Contribute:
1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📧 Contact & Support

For issues, questions, or suggestions:
- Open an issue on GitHub
- Contact the development team
- Check the documentation

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- MongoDB team for the database
- All contributors and testers
- Fitness community for inspiration

---

**Made with ❤️ for fitness enthusiasts everywhere!**

Happy Walking! 🚶‍♂️💪
