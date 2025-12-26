import 'package:equatable/equatable.dart';

enum BookingStatus { pending, confirmed, completed, cancelled }

class Booking extends Equatable {
  final String id;
  final String userId;
  final String serviceId;
  final DateTime bookingDate;
  final DateTime bookingTime;
  final String address;
  final String phoneNumber;
  final String? notes;
  final BookingStatus status;
  final double totalPrice;
  final bool paid;
  final DateTime createdAt;

  const Booking({
    required this.id,
    required this.userId,
    required this.serviceId,
    required this.bookingDate,
    required this.bookingTime,
    required this.address,
    required this.phoneNumber,
    this.notes,
    this.status = BookingStatus.pending,
    required this.totalPrice,
    this.paid = false,
    required this.createdAt,
  });

  Booking copyWith({
    String? id,
    String? userId,
    String? serviceId,
    DateTime? bookingDate,
    DateTime? bookingTime,
    String? address,
    String? phoneNumber,
    String? notes,
    BookingStatus? status,
    double? totalPrice,
    bool? paid,
    DateTime? createdAt,
  }) {
    return Booking(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      serviceId: serviceId ?? this.serviceId,
      bookingDate: bookingDate ?? this.bookingDate,
      bookingTime: bookingTime ?? this.bookingTime,
      address: address ?? this.address,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      totalPrice: totalPrice ?? this.totalPrice,
      paid: paid ?? this.paid,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id, userId, serviceId, bookingDate, bookingTime, address,
    phoneNumber, notes, status, totalPrice, paid, createdAt
  ];
}
