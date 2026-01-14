import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/car.dart';
import '../repositories/car_repository.dart';

class GetCarDetailsUseCase {
  final CarRepository repository;

  GetCarDetailsUseCase(this.repository);

  Future<Either<Failure, Car>> call(String id) async {
    return await repository.getCarDetails(id);
  }
}
