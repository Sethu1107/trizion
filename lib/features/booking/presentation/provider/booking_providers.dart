import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/booking_remote_datasource.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../presenter/booking_presenter.dart';

// DataSource
final bookingRemoteDataSourceProvider = Provider<BookingRemoteDataSource>((
  ref,
) {
  return BookingRemoteDataSourceImpl();
});

// Repository
final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  return BookingRepositoryImpl(ref.read(bookingRemoteDataSourceProvider));
});

// UseCase
final createBookingUseCaseProvider = Provider<CreateBookingUseCase>((ref) {
  return CreateBookingUseCase(ref.read(bookingRepositoryProvider));
});

// Notifier
final bookingNotifierProvider = NotifierProvider<BookingNotifier, BookingState>(
  () {
    return BookingNotifier();
  },
);
