import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hatimcleany/models/index.dart' hide User;
import 'package:hatimcleany/config/constants.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  late final SupabaseClient _client;

  factory SupabaseService() {
    return _instance;
  }

  SupabaseService._internal();

  SupabaseClient get client => _client;

  Future<void> initialize() async {
    final supabaseUrl = AppConstants.supabaseUrl;
    final anonKey = AppConstants.supabaseAnonKey;
    if (supabaseUrl.isEmpty || anonKey.isEmpty) {
      throw Exception(
        'Supabase credentials not configured!\n'
        'Please set supabaseUrl and supabaseAnonKey in lib/config/constants.dart.'
      );
    }
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: anonKey,
    );
    _client = Supabase.instance.client;
  }

  // Auth Methods
  Future<AuthResponse> signUp(String email, String password) async {
    return await _client.auth.signUp(email: email, password: password);
  }

  Future<AuthResponse> signIn(String email, String password) async {
    return await _client.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<void> deleteUserAccount(String userId) async {
    try {
      // Get current user's JWT token
      final session = _client.auth.currentSession;
      
      print('=== DELETE ACCOUNT DEBUG ===');
      print('Session is null: ${session == null}');
      print('Access token is empty: ${session?.accessToken.isEmpty ?? true}');
      
      if (session == null || session.accessToken.isEmpty) {
        throw Exception('User must be authenticated to delete account');
      }

      print('Authorization header: Bearer ${session.accessToken.substring(0, 20)}...');

      // Call Edge Function with Authorization header
      final response = await _client.functions.invoke(
        'delete-user',
        headers: {
          'Authorization': 'Bearer ${session.accessToken}',
        },
      );

      print('Response status: ${response.status}');
      print('Response data: ${response.data}');

      // Check if the response contains an error
      final responseData = response.data as Map<String, dynamic>;
      if (responseData['error'] != null) {
        throw Exception(responseData['error']);
      }

      // Sign out the user after successful deletion
      await signOut();
      print('=== DELETE ACCOUNT SUCCESS ===');
    } catch (e) {
      print('=== DELETE ACCOUNT ERROR: $e ===');
      throw Exception('Failed to delete account: $e');
    }
  }


  User? getCurrentUser() {
    final session = _client.auth.currentSession;
    return session?.user;
  }

  bool isLoggedIn() {
    return _client.auth.currentSession != null;
  }

  // User Profile Methods
  Future<void> createUserProfile({
    required String userId,
    required String name,
    required String email,
  }) async {
    await _client.from('user_profiles').insert({
      'user_id': userId,
      'name': name,
      'email': email,
      'is_admin': false,
    }).select();
  }

  Future<Map<String, dynamic>> getUserProfile(String userId) async {
    final response = await _client
        .from('user_profiles')
        .select()
        .eq('user_id', userId)
        .single();
    return response;
  }

  Future<void> updateUserProfile(String userId, Map<String, dynamic> data) async {
    await _client
        .from('user_profiles')
        .update(data)
        .eq('user_id', userId);
  }

  // Services Methods
  Future<List<CleaningService>> getServices() async {
    final response = await _client
        .from('services')
        .select()
        .eq('is_active', true);
    
    return (response as List)
        .map((e) => _mapToCleaningService(e))
        .toList();
  }

  Future<CleaningService> getServiceById(String serviceId) async {
    final response = await _client
        .from('services')
        .select()
        .eq('id', serviceId)
        .single();
    
    return _mapToCleaningService(response);
  }

  Future<List<CleaningService>> getServicesByCategory(String category) async {
    final response = await _client
        .from('services')
        .select()
        .eq('category', category)
        .eq('is_active', true);
    
    return (response as List)
        .map((e) => _mapToCleaningService(e))
        .toList();
  }

  Future<CleaningService> addService(CleaningService service) async {
    final response = await _client
        .from('services')
        .insert({
          'name': service.name,
          'description': service.description,
          'price': service.price,
          'image_url': service.imageUrl,
          'category': service.category,
          'duration_minutes': service.durationMinutes,
          'is_active': service.isActive,
          'created_at': DateTime.now().toIso8601String(),
        })
        .select()
        .single();
    
    return _mapToCleaningService(response);
  }

  Future<void> updateService(String serviceId, CleaningService service) async {
    await _client
        .from('services')
        .update({
          'name': service.name,
          'description': service.description,
          'price': service.price,
          'image_url': service.imageUrl,
          'category': service.category,
          'duration_minutes': service.durationMinutes,
          'is_active': service.isActive,
        })
        .eq('id', serviceId);
  }

  Future<void> deleteService(String serviceId) async {
    await _client
        .from('services')
        .delete()
        .eq('id', serviceId);
  }

  // Booking Methods
  Future<Booking> createBooking(Booking booking) async {
    final response = await _client
        .from('bookings')
        .insert({
          'user_id': booking.userId,
          'service_id': booking.serviceId,
          'booking_date': booking.bookingDate.toIso8601String(),
          'booking_time': booking.bookingTime.toIso8601String(),
          'address': booking.address,
          'phone_number': booking.phoneNumber,
          'notes': booking.notes,
          'status': booking.status.toString().split('.').last,
          'total_price': booking.totalPrice,
          'paid': booking.paid,
          'created_at': DateTime.now().toIso8601String(),
        })
        .select()
        .single();
    
    return _mapToBooking(response);
  }

  Future<List<Booking>> getUserBookings(String userId) async {
    final response = await _client
        .from('bookings')
        .select()
        .eq('user_id', userId);
    
    return (response as List)
        .map((e) => _mapToBooking(e))
        .toList();
  }

  Future<List<Booking>> getUpcomingBookings(String userId) async {
    final response = await _client
        .from('bookings')
        .select()
        .eq('user_id', userId)
        .gte('booking_date', DateTime.now().toIso8601String());
    
    return (response as List)
        .map((e) => _mapToBooking(e))
        .toList();
  }

  Future<void> updateBookingStatus(String bookingId, String status) async {
    await _client
        .from('bookings')
        .update({'status': status})
        .eq('id', bookingId);
  }

  // Review Methods
  Future<Review> submitReview(Review review) async {
    final response = await _client
        .from('reviews')
        .insert({
          'user_id': review.userId,
          'service_id': review.serviceId,
          'rating': review.rating,
          'comment': review.comment,
          'created_at': DateTime.now().toIso8601String(),
        })
        .select()
        .single();
    
    return _mapToReview(response);
  }

  Future<List<Review>> getServiceReviews(String serviceId) async {
    final response = await _client
        .from('reviews')
        .select()
        .eq('service_id', serviceId);
    
    return (response as List)
        .map((e) => _mapToReview(e))
        .toList();
  }

  Future<double> getAverageRating(String serviceId) async {
    final response = await _client
        .from('reviews')
        .select('rating')
        .eq('service_id', serviceId);
    
    if ((response as List).isEmpty) return 0.0;
    
    double sum = 0;
    for (var item in response) {
      sum += item['rating'] as int;
    }
    return sum / response.length;
  }

  // Helper Methods
  CleaningService _mapToCleaningService(Map<String, dynamic> data) {
    return CleaningService(
      id: data['id'] as String,
      name: data['name'] as String,
      description: data['description'] as String,
      nameAr: data['name_ar'] as String?,
      descriptionAr: data['description_ar'] as String?,
      price: (data['price'] as num).toDouble(),
      imageUrl: data['image_url'] as String?,
      category: data['category'] as String,
      durationMinutes: data['duration_minutes'] as int,
      averageRating: (data['average_rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: data['review_count'] as int? ?? 0,
      isActive: data['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(data['created_at'] as String),
    );
  }

  Booking _mapToBooking(Map<String, dynamic> data) {
    return Booking(
      id: data['id'] as String,
      userId: data['user_id'] as String,
      serviceId: data['service_id'] as String,
      bookingDate: DateTime.parse(data['booking_date'] as String),
      bookingTime: DateTime.parse(data['booking_time'] as String),
      address: data['address'] as String,
      phoneNumber: data['phone_number'] as String,
      notes: data['notes'] as String?,
      status: _mapToBookingStatus(data['status'] as String),
      totalPrice: (data['total_price'] as num).toDouble(),
      paid: data['paid'] as bool? ?? false,
      createdAt: DateTime.parse(data['created_at'] as String),
    );
  }

  Review _mapToReview(Map<String, dynamic> data) {
    return Review(
      id: data['id'] as String,
      userId: data['user_id'] as String,
      serviceId: data['service_id'] as String,
      rating: data['rating'] as int,
      comment: data['comment'] as String,
      createdAt: DateTime.parse(data['created_at'] as String),
    );
  }

  BookingStatus _mapToBookingStatus(String status) {
    switch (status) {
      case 'pending':
        return BookingStatus.pending;
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'completed':
        return BookingStatus.completed;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.pending;
    }
  }
}
