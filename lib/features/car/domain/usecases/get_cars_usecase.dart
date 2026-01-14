import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/car.dart';
import '../repositories/car_repository.dart';

/// Use case to fetch a list of available cars.
class GetCarsUseCase {
  final CarRepository repository;

  GetCarsUseCase(this.repository);

  Future<Either<Failure, List<Car>>> call() async {
    return await repository.getCars();
  }
}
