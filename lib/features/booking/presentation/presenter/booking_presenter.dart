import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/booking.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../provider/booking_providers.dart';

/// State class for Booking.
abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingSuccess extends BookingState {
  final Booking booking;
  BookingSuccess(this.booking);
}

class BookingError extends BookingState {
  final String message;
  BookingError(this.message);
}

/// Manages the state of Booking creation.
class BookingNotifier extends Notifier<BookingState> {
  late final CreateBookingUseCase _createBookingUseCase;

  @override
  BookingState build() {
    _createBookingUseCase = ref.read(createBookingUseCaseProvider);
    return BookingInitial();
  }

  Future<void> createBooking(Booking booking) async {
    state = BookingLoading();
    final result = await _createBookingUseCase.call(booking);
    result.fold(
      (failure) => state = BookingError(failure.message),
      (booking) => state = BookingSuccess(booking),
    );
  }
}
