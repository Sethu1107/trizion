import '../../domain/entities/car.dart';

class CarModel extends Car {
  const CarModel({
    required super.id,
    required super.name,
    required super.brand,
    required super.pricePerDay,
    required super.imageUrl,
    required super.description,
    required super.seats,
    required super.transmission,
    required super.fuelType,
    required super.engine,
  });

  // Mock data doesn't necessarily need fromJson but good practice
}
