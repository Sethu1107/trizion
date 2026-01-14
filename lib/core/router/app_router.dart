import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'route_names.dart';
import '../../features/auth/presentation/view/login_page.dart';

import '../../features/car/presentation/view/car_list_page.dart';
import '../../features/car/presentation/view/car_details_page.dart';
import '../../features/booking/presentation/view/booking_form_page.dart';
import '../../features/booking/presentation/view/booking_success_page.dart';
import '../../features/booking/domain/entities/booking.dart';

// Placeholder screens for now
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen(this.title, {super.key});
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text(title)));
}

/// Configuration for GoRouter.
///
/// Sets up the initial route and defines all application routes.
final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: RouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        name: RouteNames.signup,
        builder: (context, state) => const PlaceholderScreen("Signup Page"),
      ),
      GoRoute(
        path: '/cars',
        name: RouteNames.carList,
        builder: (context, state) => const CarListPage(),
        routes: [
          GoRoute(
            path: 'details/:id',
            name: RouteNames.carDetails,
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return CarDetailsPage(carId: id);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/book/:carId',
        name: RouteNames.bookingForm,
        builder: (context, state) {
          final carId = state.pathParameters['carId']!;
          // We can pass extra if needed, but for now just carId.
          // We might need to fetch price or pass it.
          // Ideally fetch in BookingForm, but for MVP we can pass via extra.
          final extra = state.extra as Map<String, dynamic>?;
          final price = extra?['price'] as double? ?? 100.0;
          return BookingFormPage(carId: carId, pricePerDay: price);
        },
      ),
      GoRoute(
        path: '/booking-success',
        name: RouteNames.bookingSuccess,
        builder: (context, state) {
          final booking = state.extra as Booking?;
          return BookingSuccessPage(booking: booking);
        },
      ),
    ],
  );
});
