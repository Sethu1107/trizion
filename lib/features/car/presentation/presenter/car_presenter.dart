import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/car.dart';
import '../../domain/usecases/get_cars_usecase.dart';
import '../provider/car_providers.dart';

/// State class for Car List.
abstract class CarState {}

class CarInitial extends CarState {}

class CarLoading extends CarState {}

class CarLoaded extends CarState {
  final List<Car> cars;
  CarLoaded(this.cars);
}

class CarError extends CarState {
  final String message;
  CarError(this.message);
}

/// Manages the state of the Car List.
class CarNotifier extends Notifier<CarState> {
  late final GetCarsUseCase _getCarsUseCase;

  @override
  CarState build() {
    _getCarsUseCase = ref.read(getCarsUseCaseProvider);
    Future.microtask(() => loadCars());
    return CarInitial();
  }

  Future<void> loadCars() async {
    state = CarLoading();
    final result = await _getCarsUseCase.call();
    result.fold(
      (failure) => state = CarError(failure.message),
      (cars) => state = CarLoaded(cars),
    );
  }
}
