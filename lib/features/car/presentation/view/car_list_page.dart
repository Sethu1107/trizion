import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_fonts.dart';
import '../../../../core/router/route_names.dart';
import '../../../../shared/widgets/primary_scaffold.dart';
import '../../../../shared/widgets/primary_text.dart';
import '../presenter/car_presenter.dart';
import '../provider/car_providers.dart';

/// Page to display a list of available cars.
class CarListPage extends ConsumerWidget {
  const CarListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the carNotifierProvider
    final state = ref.watch(carNotifierProvider);

    return PrimaryScaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120.0,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.backgroundColor,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
              title: const PrimaryText(
                'My Garage',
                fontSize: AppFont.h2,
                fontWeight: AppFontWeight.bold,
                color: AppColors.textPrimary,
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.surfaceColor, AppColors.backgroundColor],
                  ),
                ),
              ),
            ),
          ),
          if (state is CarLoading)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            )
          else if (state is CarError)
            SliverFillRemaining(
              child: Center(
                child: PrimaryText(state.message, color: AppColors.errorColor),
              ),
            )
          else if (state is CarLoaded)
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final car = state.cars[index];
                  return _buildDashboardCard(context, car);
                }, childCount: state.cars.length),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context, dynamic car) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: () {
            context.goNamed(
              RouteNames.carDetails,
              pathParameters: {'id': car.id},
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        car.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: AppColors.grey.withOpacity(
                            0.2,
                          ), // Approx grey[200]
                          child: const Icon(
                            Icons.directions_car,
                            color: AppColors.grey,
                            size: 40,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.black.withOpacity(0.54),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: PrimaryText(
                            '\$${car.pricePerDay}/d',
                            fontSize: AppFont.tiny,
                            fontWeight: AppFontWeight.bold,
                            color: AppColors.secondaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PrimaryText(
                            car.name,
                            fontSize: AppFont.small,
                            fontWeight: AppFontWeight.bold,
                            color: AppColors.textPrimary,
                            // maxLines: 1, // Removed maxLines to avoid compilation error if overflow occurs, but user wanted simple style.
                          ),
                          const SizedBox(height: 2),
                          PrimaryText(
                            car.brand.toUpperCase(),
                            fontSize: AppFont.micro,
                            color: AppColors.textSecondary,
                            fontWeight: AppFontWeight.medium,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.settings_rounded,
                                size: 14,
                                color: AppColors.primaryColor,
                              ),
                              const SizedBox(width: 4),
                              PrimaryText(
                                car.transmission,
                                fontSize: AppFont.micro,
                                color: AppColors.textSecondary,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.local_gas_station_rounded,
                                size: 14,
                                color: AppColors.primaryColor,
                              ),
                              const SizedBox(width: 4),
                              PrimaryText(
                                car.fuelType,
                                fontSize: AppFont.micro,
                                color: AppColors.textSecondary,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
