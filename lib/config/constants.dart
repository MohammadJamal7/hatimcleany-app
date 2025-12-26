// Application Constants and Configuration

class AppConstants {
  // API
  static const String supabaseUrl = 'https://mbivuqqrjkotzohujuls.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1iaXZ1cXFyamtvdHpvaHVqdWxzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY3NjEzOTEsImV4cCI6MjA4MjMzNzM5MX0.NM0Z9BZOk9sugllsePvmI356TPYRfeLNlnTzTWz2pAQ';

  // App Info
  static const String appName = 'Hatim Cleaners';
  static const String appVersion = '1.0.0';
  static const String companyName = 'Hatim Cleaning Services';
  static const String companyLocation = 'Jordan';

  // Service Categories
  static const List<String> serviceCategories = [
    'Home Cleaning',
    'Office Cleaning',
    'Carpet Cleaning',
    'Window Cleaning',
    'Post-Construction',
    'Disinfection',
    'Upholstery Cleaning',
    'Floor Polishing',
    'Water Tank',
    'Other Services',
  ];

  // Booking
  static const int minBookingAdvanceHours = 24;
  static const int maxBookingDaysAhead = 90;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxAddressLength = 500;
  static const int maxNotesLength = 500;

  // Rating
  static const int minRating = 1;
  static const int maxRating = 5;

  // Timeouts
  static const Duration requestTimeout = Duration(seconds: 30);
  static const Duration splashDuration = Duration(seconds: 3);

  // Firebase/Analytics (optional)
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;

  // Debugging
  static const bool enableLogging = true;
  static const bool debugHttpRequests = true;
}

// Dummy service data for testing/demo
class DummyData {
  static final List<Map<String, dynamic>> dummyServices = [
    {
      'id': '1',
      'name': 'Home Cleaning',
      'description': 'Complete home cleaning service including all rooms',
      'price': 45.00,
      'category': 'Home Cleaning',
      'duration_minutes': 120,
      'average_rating': 4.8,
      'review_count': 156,
    },
    {
      'id': '2',
      'name': 'Office Cleaning',
      'description': 'Professional office cleaning service',
      'price': 60.00,
      'category': 'Office Cleaning',
      'duration_minutes': 90,
      'average_rating': 4.6,
      'review_count': 98,
    },
    {
      'id': '3',
      'name': 'Carpet Cleaning',
      'description': 'Deep carpet and upholstery cleaning',
      'price': 55.00,
      'category': 'Carpet Cleaning',
      'duration_minutes': 60,
      'average_rating': 4.9,
      'review_count': 203,
    },
    {
      'id': '4',
      'name': 'Window Cleaning',
      'description': 'Interior and exterior window cleaning',
      'price': 35.00,
      'category': 'Window Cleaning',
      'duration_minutes': 45,
      'average_rating': 4.7,
      'review_count': 142,
    },
  ];
}
