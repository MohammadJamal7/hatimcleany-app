# Quick Start Guide - Hatim Cleaners App

## 🚀 Get Started in 5 Minutes

### Step 1: Prepare Supabase
1. Go to https://supabase.com and sign up
2. Create a new project
3. Go to Project Settings → API
4. Copy your **Project URL** and **Anon Key**

### Step 2: Update Credentials
Edit `lib/services/supabase_service.dart`:
```dart
Future<void> initialize() async {
  await Supabase.initialize(
    url: 'https://your-project.supabase.co', // Paste Project URL
    anonKey: 'eyJhbGc...', // Paste Anon Key
  );
  _client = Supabase.instance.client;
}
```

### Step 3: Create Database Tables
Go to Supabase Dashboard → SQL Editor and run:

```sql
-- Create user_profiles table
CREATE TABLE user_profiles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name VARCHAR(255),
  phone_number VARCHAR(20),
  address TEXT,
  is_admin BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Create services table
CREATE TABLE services (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  price DECIMAL(10, 2) NOT NULL,
  image_url TEXT,
  category VARCHAR(100) NOT NULL,
  duration_minutes INTEGER NOT NULL,
  average_rating DECIMAL(3, 2) DEFAULT 0,
  review_count INTEGER DEFAULT 0,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Create bookings table
CREATE TABLE bookings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  service_id UUID NOT NULL REFERENCES services(id) ON DELETE CASCADE,
  booking_date DATE NOT NULL,
  booking_time TIMESTAMP NOT NULL,
  address TEXT NOT NULL,
  phone_number VARCHAR(20) NOT NULL,
  notes TEXT,
  status VARCHAR(50) DEFAULT 'pending',
  total_price DECIMAL(10, 2) NOT NULL,
  paid BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Create reviews table
CREATE TABLE reviews (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  service_id UUID NOT NULL REFERENCES services(id) ON DELETE CASCADE,
  rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
  comment TEXT,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### Step 4: Install Dependencies
```bash
cd hatimcleany
flutter pub get
```

### Step 5: Run the App
```bash
flutter run
```

## 📱 Test the App

### Create Test Account
1. Click "Sign Up"
2. Email: `test@example.com`
3. Password: `Test123!`
4. Accept privacy policy

### Add Sample Services (Supabase Dashboard)
Go to Services table and insert:

```
Name: Home Cleaning
Description: Complete home cleaning service
Price: 45.00
Category: Home Cleaning
Duration Minutes: 120
```

### Test Booking Flow
1. Log in
2. Tap on a service
3. Tap "Book Now"
4. Select date & time
5. Enter address
6. Confirm

## 🔧 Customization

### Change App Colors
Edit `lib/config/theme.dart`:
```dart
static const Color primaryColor = Color(0xFF2196F3); // Change here
static const Color accentColor = Color(0xFF4CAF50); // Or here
```

### Add More Languages
Edit `lib/l10n/app_localizations.dart`:
```dart
static const Map<String, String> _fr = {
  'home': 'Accueil',
  'services': 'Services',
  // ... add more translations
};
```

Then add to locales:
```dart
supportedLocales: const [
  Locale('en'),
  Locale('ar'),
  Locale('fr'), // Add new language
],
```

### Update Company Info
Edit `lib/config/constants.dart`:
```dart
static const String appName = 'Your Company Name';
static const String companyLocation = 'Your City, Country';
```

## ⚠️ Important Notes

1. **User ID Issue**: Replace `'current_user_id'` with actual auth user ID:
   ```dart
   final userId = context.read<AuthBloc>().state.userId;
   ```

2. **Image URLs**: Service images need to be uploaded to Supabase Storage

3. **Payment**: Implement payment gateway for online payments (currently cash on delivery)

4. **Admin Panel**: Create admin dashboard for service management

## 📚 File Structure Quick Reference

- `lib/main.dart` - App entry point & routing
- `lib/config/theme.dart` - UI theme
- `lib/config/constants.dart` - App constants
- `lib/bloc/` - Business logic (Auth, Services, Bookings, Reviews)
- `lib/screens/` - UI screens
- `lib/models/` - Data models
- `lib/services/` - Backend integration
- `lib/widgets/` - Reusable UI components
- `lib/l10n/` - Localization/translations

## 🆘 Troubleshooting

**"Supabase connection failed"**
- Check URL and Anon Key are correct
- Verify internet connection
- Check Supabase project is active

**"Authentication error"**
- Ensure email format is valid
- Password must be 6+ characters
- Check auth.users table in Supabase

**"State management error"**
- Ensure all BLoCs are provided in main.dart
- Check event dispatching is correct
- Verify state transitions

## 📖 More Information

See `IMPLEMENTATION_GUIDE.md` for detailed documentation.

## 🎉 You're Ready!

Your Hatim Cleaners app is ready for development!

---
Happy coding! 🚀
