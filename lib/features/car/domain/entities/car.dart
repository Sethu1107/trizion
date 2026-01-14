import 'package:equatable/equatable.dart';

/// Represents a Car entity.
class Car extends Equatable {
  final String id;
  final String name;
  final String brand;
  final double pricePerDay;
  final String imageUrl;
  final String description;
  final int seats;
  final String transmission;
  final String fuelType;
  final String engine;

  const Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.pricePerDay,
    required this.imageUrl,
    required this.description,
    required this.seats,
    required this.transmission,
    required this.fuelType,
    required this.engine,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    brand,
    pricePerDay,
    imageUrl,
    description,
    seats,
    transmission,
    fuelType,
    engine,
  ];
}
