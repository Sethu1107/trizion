import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_datasource.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, Booking>> createBooking(Booking booking) async {
    try {
      final result = await remoteDataSource.createBooking(booking);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure('Server Error'));
    }
  }
}
