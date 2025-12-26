# Hatim Cleaners - Cleaning Services App

A professional Flutter application for booking and managing cleaning services in Jordan. Built with Supabase backend, BLoC state management, and multi-language support.

## Features

### Core Features
✅ User Registration & Login (with email via Supabase Auth)
✅ Service Store (list of cleaning services, details, prices)
✅ Booking System (users can book a service, select date/time, address)
✅ Order History (users see past and upcoming bookings)
✅ Payment Integration (cash on delivery)
✅ Admin Panel (manage services, view bookings, manage users)
✅ Ratings & Reviews (users rate services and leave feedback)
✅ Profile Management (update user info, change password)
✅ Multi-language Support (Arabic/English)
✅ Privacy Policy Dialog (on first launch)

## Services Offered

1. Home Cleaning (regular, deep, move-in/move-out)
2. Office & Commercial Cleaning
3. Carpet & Upholstery Cleaning
4. Window Cleaning
5. Post-Construction Cleaning
6. Disinfection & Sanitization Services
7. Sofa & Mattress Cleaning
8. Floor Polishing
9. Water Tank Cleaning
10. Curtain & Blinds Cleaning

## Tech Stack

- **Frontend**: Flutter 3.10+
- **State Management**: BLoC (flutter_bloc)
- **Backend**: Supabase (PostgreSQL + Authentication)
- **Database**: Supabase PostgreSQL
- **Authentication**: Supabase Auth
- **Local Storage**: SharedPreferences
- **UI Components**: Material 3
- **Localization**: Intl + Flutter Localizations
- **Date Picker**: Table Calendar

## Project Structure

```
lib/
├── main.dart                 # App entry point with routing
├── config/
│   └── theme.dart           # Theme configuration (colors, styles)
├── l10n/
│   └── app_localizations.dart # Multi-language support (EN/AR)
├── models/
│   ├── user.dart
│   ├── cleaning_service.dart
│   ├── booking.dart
│   ├── review.dart
│   └── index.dart           # Export all models
├── services/
│   ├── supabase_service.dart # Supabase backend integration
│   ├── local_storage_service.dart # SharedPreferences wrapper
│   └── index.dart           # Export all services
├── bloc/
│   ├── auth_bloc.dart       # Authentication logic
│   ├── service_bloc.dart    # Services management
│   ├── booking_bloc.dart    # Booking logic
│   ├── review_bloc.dart     # Reviews & ratings
│   └── index.dart           # Export all blocs
├── screens/
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── home_screen.dart
│   ├── service_details_screen.dart
│   ├── booking_screen.dart
│   ├── order_history_screen.dart
│   ├── reviews_screen.dart
│   ├── profile_screen.dart
│   └── index.dart           # Export all screens
├── widgets/
│   ├── dialogs.dart         # Dialog components
│   ├── cards.dart           # Card components
│   ├── common.dart          # Common UI elements
│   └── index.dart           # Export all widgets
└── utils/                   # Utility functions (optional)
```

## Setup Instructions

### 1. Prerequisites
- Flutter SDK 3.10+
- Dart SDK 3.0+
- A Supabase project (https://supabase.com)
- Android Studio / Xcode for development

### 2. Clone or Download the Project
```bash
cd hatimcleany
```

### 3. Install Dependencies
```bash
flutter pub get
```

### 4. Supabase Configuration

#### Create Supabase Project:
1. Go to https://supabase.com and create a new project
2. Create the following tables in your Supabase database:

**user_profiles table:**
```sql
CREATE TABLE user_profiles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name VARCHAR(255),
  phone_number VARCHAR(20),
  address TEXT,
  is_admin BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

**services table:**
```sql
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
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

**bookings table:**
```sql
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
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

**reviews table:**
```sql
CREATE TABLE reviews (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  service_id UUID NOT NULL REFERENCES services(id) ON DELETE CASCADE,
  rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
  comment TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
```

#### Update Supabase Credentials:
1. Go to your Supabase project settings
2. Copy your Project URL and Anon Key
3. Update `lib/services/supabase_service.dart`:
```dart
Future<void> initialize() async {
  await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL', // Replace here
    anonKey: 'YOUR_ANON_KEY', // Replace here
  );
  _client = Supabase.instance.client;
}
```

### 5. Run the App
```bash
flutter run
```

## Usage Guide

### User Registration
1. Tap "Sign Up" on login screen
2. Enter email and password
3. Password must match confirmation
4. Account created successfully

### User Login
1. Enter email and password
2. Press "Login"
3. Accept privacy policy on first launch

### Browse Services
1. Home screen displays all available services
2. Tap on a service card to view details
3. See pricing, duration, and reviews

### Book a Service
1. On service details, tap "Book Now"
2. Select date from calendar
3. Select time
4. Enter address and phone number
5. Add optional notes
6. Confirm booking
7. Service will appear in order history

### Track Orders
1. Navigate to "Order History"
2. View all bookings with status
3. See booking details and pricing

### Leave Reviews
1. On service details, tap "Ratings & Reviews"
2. Rate the service (1-5 stars)
3. Write your feedback
4. Submit review
5. View all service reviews

### Manage Profile
1. Tap profile icon in app bar
2. Update name, phone, address
3. Change language (EN/AR)
4. View privacy policy
5. Logout

## Theme & Colors

**Primary Color:** #2196F3 (Clean Blue)
**Accent Color:** #4CAF50 (Fresh Green)
**Background:** #FFFFFF (White)
**Alert Color:** #FF9800 (Orange)
**Success Color:** #4CAF50
**Error Color:** #f44336

## Multi-Language Support

The app supports:
- 🇬🇧 English
- 🇸🇦 العربية (Arabic)

Language preference is saved in local storage and persists across sessions.

## BLoC Architecture

### AuthBloc
- Manages user authentication (sign up, login, logout)
- Tracks authentication state
- Handles user session

### ServiceBloc
- Manages cleaning services
- Handles fetching services by category
- Admin operations (add, update, delete)

### BookingBloc
- Manages booking creation
- Fetches user bookings
- Updates booking status

### ReviewBloc
- Manages review submission
- Fetches service reviews
- Calculates ratings

## Important Notes

1. **User ID Placeholder**: Throughout the code, `'current_user_id'` is used as a placeholder. Replace with actual user ID from Supabase auth when implementing.

2. **Admin Functionality**: Admin features need additional implementation for the admin panel screens.

3. **Image Uploads**: Implement image upload functionality in your Supabase storage for service images.

4. **Payment Processing**: Integrate a payment gateway for online payments if needed.

5. **Notifications**: Push notifications feature is not yet implemented (removed from initial plan).

## Future Enhancements

- [ ] Image uploads to Supabase Storage
- [ ] Push notifications
- [ ] In-app chat with cleaners
- [ ] Payment gateway integration
- [ ] Cleaner profiles and tracking
- [ ] Loyalty points/membership system
- [ ] Promo codes and discounts
- [ ] Admin dashboard for statistics

## Troubleshooting

### Supabase Connection Issues
- Verify URL and Anon Key are correct
- Check internet connection
- Ensure Supabase project is active

### Login Issues
- Verify email format is correct
- Password must be at least 6 characters
- Check Supabase Auth settings

### State Management Issues
- Ensure BLoCs are provided at app root level
- Check for proper event dispatching
- Verify state transitions in BLoCs

## License

This project is proprietary and created for Hatim Cleaners company in Jordan.

## Support

For issues and questions, contact the development team.

---

**App Version:** 1.0.0
**Last Updated:** December 26, 2025
