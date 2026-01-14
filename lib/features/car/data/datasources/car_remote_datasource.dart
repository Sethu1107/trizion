import '../models/car_model.dart';

/// Remote Data Source for Car operations.
abstract class CarRemoteDataSource {
  Future<List<CarModel>> getCars();
}

class CarRemoteDataSourceImpl implements CarRemoteDataSource {
  @override
  Future<List<CarModel>> getCars() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate delay
    return [
      const CarModel(
        id: '1',
        brand: 'Tesla',
        name: 'Model S',
        pricePerDay: 120.0,
        imageUrl:
            'https://images.unsplash.com/photo-1617788138017-80ad40651399?q=80&w=2070&auto=format&fit=crop',
        description: 'Electric luxury sedan with autopilot capabilities.',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Electric',
        engine: 'Dual Motor',
      ),
      const CarModel(
        id: '2',
        brand: 'BMW',
        name: 'M4 Competition',
        pricePerDay: 150.0,
        imageUrl:
            'https://images.unsplash.com/photo-1617531653332-bd46c24f2068?q=80&w=2115&auto=format&fit=crop',
        description: 'High performance sports coupe.',
        seats: 4,
        transmission: 'Automatic',
        fuelType: 'Petrol',
        engine: '3.0L Straight-6',
      ),
      const CarModel(
        id: '3',
        brand: 'Mercedes',
        name: 'C-Class',
        pricePerDay: 85.0,
        imageUrl:
            'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?q=80&w=2070&auto=format&fit=crop',
        description: 'Luxury sedan with premium comfort and performance.',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Petrol',
        engine: '2.0L I4',
      ),
      const CarModel(
        id: '4',
        brand: 'Ford',
        name: 'Mustang',
        pricePerDay: 90.0,
        imageUrl:
            'https://images.unsplash.com/photo-1584345604476-8ec5e12e42dd?q=80&w=2070&auto=format&fit=crop',
        description: 'Classic american muscle car.',
        seats: 4,
        transmission: 'Manual',
        fuelType: 'Petrol',
        engine: '5.0L V8',
      ),
      const CarModel(
        id: '5',
        brand: 'Audi',
        name: 'R8 V10',
        pricePerDay: 250.0,
        imageUrl:
            'https://images.unsplash.com/photo-1603584173870-7f23fdae1b7a?q=80&w=2069&auto=format&fit=crop',
        description: 'Everyday supercar with a screaming V10 engine.',
        seats: 2,
        transmission: 'Automatic',
        fuelType: 'Petrol',
        engine: '5.2L V10',
      ),
      const CarModel(
        id: '8',
        brand: 'Land Rover',
        name: 'Range Rover Sport',
        pricePerDay: 180.0,
        imageUrl:
            'https://images.unsplash.com/photo-1605559424843-9e4c228bf1c2?q=80&w=2070&auto=format&fit=crop',
        description: 'Ultimate luxury and off-road capability.',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Diesel',
        engine: '3.0L V6',
      ),
    ];
  }
}
