import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hatimcleany/models/index.dart';
import 'package:hatimcleany/services/index.dart';

// Events
abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object> get props => [];
}

class CreateBookingEvent extends BookingEvent {
  final Booking booking;

  const CreateBookingEvent({required this.booking});

  @override
  List<Object> get props => [booking];
}

class FetchUserBookingsEvent extends BookingEvent {
  final String userId;

  const FetchUserBookingsEvent({required this.userId});

  @override
  List<Object> get props => [userId];
}

class FetchUpcomingBookingsEvent extends BookingEvent {
  final String userId;

  const FetchUpcomingBookingsEvent({required this.userId});

  @override
  List<Object> get props => [userId];
}

class UpdateBookingStatusEvent extends BookingEvent {
  final String bookingId;
  final String status;

  const UpdateBookingStatusEvent({required this.bookingId, required this.status});

  @override
  List<Object> get props => [bookingId, status];
}

// States
abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object> get props => [];
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingLoading extends BookingState {
  const BookingLoading();
}

class BookingLoaded extends BookingState {
  final List<Booking> bookings;

  const BookingLoaded({required this.bookings});

  @override
  List<Object> get props => [bookings];
}

class BookingCreated extends BookingState {
  final Booking booking;

  const BookingCreated({required this.booking});

  @override
  List<Object> get props => [booking];
}

class BookingError extends BookingState {
  final String message;

  const BookingError({required this.message});

  @override
  List<Object> get props => [message];
}

// BLoC
class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final SupabaseService supabaseService;

  BookingBloc({required this.supabaseService}) : super(const BookingInitial()) {
    on<CreateBookingEvent>(_onCreateBooking);
    on<FetchUserBookingsEvent>(_onFetchUserBookings);
    on<FetchUpcomingBookingsEvent>(_onFetchUpcomingBookings);
    on<UpdateBookingStatusEvent>(_onUpdateBookingStatus);
  }

  Future<void> _onCreateBooking(CreateBookingEvent event, Emitter<BookingState> emit) async {
    emit(const BookingLoading());
    try {
      final booking = await supabaseService.createBooking(event.booking);
      emit(BookingCreated(booking: booking));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onFetchUserBookings(FetchUserBookingsEvent event, Emitter<BookingState> emit) async {
    emit(const BookingLoading());
    try {
      final bookings = await supabaseService.getUserBookings(event.userId);
      emit(BookingLoaded(bookings: bookings));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onFetchUpcomingBookings(FetchUpcomingBookingsEvent event, Emitter<BookingState> emit) async {
    emit(const BookingLoading());
    try {
      final bookings = await supabaseService.getUpcomingBookings(event.userId);
      emit(BookingLoaded(bookings: bookings));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onUpdateBookingStatus(UpdateBookingStatusEvent event, Emitter<BookingState> emit) async {
    emit(const BookingLoading());
    try {
      await supabaseService.updateBookingStatus(event.bookingId, event.status);
      emit(const BookingInitial());
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }
}
