import '../models/booking_model.dart';
import '../../domain/entities/booking.dart';

/// Remote Data Source for Booking operations.
abstract class BookingRemoteDataSource {
  Future<BookingModel> createBooking(Booking booking);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  @override
  Future<BookingModel> createBooking(Booking booking) async {
    await Future.delayed(const Duration(seconds: 2));
    return BookingModel(
      id: 'BK-${DateTime.now().millisecondsSinceEpoch}',
      carId: booking.carId,
      customerName: booking.customerName,
      location: booking.location,
      startDate: booking.startDate,
      endDate: booking.endDate,
      totalCost: booking.totalCost,
    );
  }
}
