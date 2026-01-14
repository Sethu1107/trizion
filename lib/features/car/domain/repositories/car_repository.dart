import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/car.dart';

/// Interface for Car Repository.
abstract class CarRepository {
  Future<Either<Failure, List<Car>>> getCars();
  Future<Either<Failure, Car>> getCarDetails(String id);
}
