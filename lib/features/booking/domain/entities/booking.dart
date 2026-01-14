import 'package:equatable/equatable.dart';

/// Represents a Booking entity.
class Booking extends Equatable {
  final String id;
  final String carId;
  final String customerName;
  final String location;
  final DateTime startDate;
  final DateTime endDate;
  final double totalCost;

  const Booking({
    required this.id,
    required this.carId,
    required this.customerName,
    required this.location,
    required this.startDate,
    required this.endDate,
    required this.totalCost,
  });

  @override
  List<Object?> get props => [
    id,
    carId,
    customerName,
    location,
    startDate,
    endDate,
    totalCost,
  ];
}
