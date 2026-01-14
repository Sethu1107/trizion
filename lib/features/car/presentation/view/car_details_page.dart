import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_fonts.dart';
import '../../../../core/router/route_names.dart';
import '../../../../shared/widgets/primary_scaffold.dart';
import '../../../../shared/widgets/primary_text.dart';
import '../provider/car_providers.dart';

/// Page to display detailed information about a specific car.
class CarDetailsPage extends ConsumerWidget {
  final String carId;

  const CarDetailsPage({super.key, required this.carId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final carAsync = ref.watch(carDetailsProvider(carId));

    return PrimaryScaffold(
      body: carAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: PrimaryText('Error: $error', color: AppColors.errorColor),
        ),
        data: (car) => CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 300.0,
              pinned: true,
              backgroundColor: AppColors.backgroundColor,
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: AppColors.white.withOpacity(0.8),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.black),
                    onPressed: () => context.pop(),
                  ),
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      car.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: AppColors.grey.withOpacity(0.2),
                        child: const Icon(
                          Icons.directions_car,
                          color: AppColors.grey,
                          size: 60,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.transparent,
                            AppColors.backgroundColor,
                          ],
                          stops: const [0.6, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              PrimaryText(
                                car.brand.toUpperCase(),
                                fontSize: AppFont.small,
                                color: AppColors.primaryColor,
                                fontWeight: AppFontWeight.bold,
                              ),
                              const SizedBox(height: 4),
                              PrimaryText(
                                car.name,
                                fontSize: AppFont.h1,
                                fontWeight: AppFontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.primaryColor.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              PrimaryText(
                                '\$${car.pricePerDay}',
                                fontSize: AppFont.h3,
                                fontWeight: AppFontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                              const PrimaryText(
                                '/day',
                                fontSize: AppFont.tiny,
                                color: AppColors.textSecondary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        _buildSpecItem(
                          Icons.airline_seat_recline_normal,
                          '${car.seats} Seats',
                        ),
                        const SizedBox(width: 12),
                        _buildSpecItem(Icons.settings, car.transmission),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildSpecItem(Icons.local_gas_station, car.fuelType),
                        const SizedBox(width: 12),
                        _buildSpecItem(Icons.speed, car.engine),
                      ],
                    ),
                    const SizedBox(height: 32),
                    const PrimaryText(
                      'Overview',
                      fontSize: AppFont.h3,
                      fontWeight: AppFontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      car.description,
                      style: const TextStyle(
                        fontSize: AppFont.body,
                        height: 1.6,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 100), // Space for FAB
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: carAsync.when(
        data: (car) => Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            border: Border(
              top: BorderSide(color: AppColors.white.withOpacity(0.05)),
            ),
          ),
          child: SafeArea(
            child: ElevatedButton(
              onPressed: () {
                context.pushNamed(
                  RouteNames.bookingForm,
                  pathParameters: {'carId': carId},
                  extra: {'price': car.pricePerDay},
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const PrimaryText(
                'Book Now',
                color: AppColors.white,
                fontSize: AppFont.large,
                fontWeight: AppFontWeight.bold,
              ),
            ),
          ),
        ),
        loading: () => const SizedBox.shrink(),
        error: (_, __) => const SizedBox.shrink(),
      ),
    );
  }

  Widget _buildSpecItem(IconData icon, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 24),
            const SizedBox(height: 8),
            PrimaryText(
              label,
              fontSize: AppFont.tiny,
              fontWeight: AppFontWeight.medium,
              color: AppColors.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
