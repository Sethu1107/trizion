import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/car_remote_datasource.dart';
import '../../data/repositories/car_repository_impl.dart';
import '../../domain/repositories/car_repository.dart';
import '../../domain/usecases/get_car_details_usecase.dart';
import '../../domain/usecases/get_cars_usecase.dart';
import '../presenter/car_presenter.dart';
import '../../domain/entities/car.dart';

// DataSource
final carRemoteDataSourceProvider = Provider<CarRemoteDataSource>((ref) {
  return CarRemoteDataSourceImpl();
});

// Repository
final carRepositoryProvider = Provider<CarRepository>((ref) {
  return CarRepositoryImpl(ref.read(carRemoteDataSourceProvider));
});

// UseCases
final getCarsUseCaseProvider = Provider<GetCarsUseCase>((ref) {
  return GetCarsUseCase(ref.read(carRepositoryProvider));
});

final getCarDetailsUseCaseProvider = Provider<GetCarDetailsUseCase>((ref) {
  return GetCarDetailsUseCase(ref.read(carRepositoryProvider));
});

// Presenter
final carNotifierProvider = NotifierProvider<CarNotifier, CarState>(() {
  return CarNotifier();
});

// Details Provider (FutureProvider family)
final carDetailsProvider = FutureProvider.family<Car, String>((ref, id) async {
  final useCase = ref.read(getCarDetailsUseCaseProvider);
  final result = await useCase(id);
  return result.fold(
    (failure) => throw Exception('Failed to load details'),
    (car) => car,
  );
});
