import '../../domain/entities/booking.dart';

/// Data Model for Booking.
class BookingModel extends Booking {
  const BookingModel({
    required super.id,
    required super.carId,
    required super.customerName,
    required super.location,
    required super.startDate,
    required super.endDate,
    required super.totalCost,
  });
}
