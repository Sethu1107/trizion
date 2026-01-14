import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/car.dart';
import '../../domain/repositories/car_repository.dart';
import '../datasources/car_remote_datasource.dart';

class CarRepositoryImpl implements CarRepository {
  final CarRemoteDataSource remoteDataSource;

  CarRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<Car>>> getCars() async {
    try {
      final cars = await remoteDataSource.getCars();
      return Right(cars);
    } catch (e) {
      return Left(ServerFailure('Server Error'));
    }
  }

  @override
  Future<Either<Failure, Car>> getCarDetails(String id) async {
    // For mock, just getting the list and filtering
    try {
      final cars = await remoteDataSource.getCars();
      final car = cars.firstWhere((element) => element.id == id);
      return Right(car);
    } catch (e) {
      return Left(ServerFailure('Server Error'));
    }
  }
}
