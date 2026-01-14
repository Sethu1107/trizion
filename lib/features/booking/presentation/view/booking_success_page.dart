import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_fonts.dart';
import '../../../../core/router/route_names.dart';
import '../../../../shared/widgets/primary_scaffold.dart';
import '../../../../shared/widgets/primary_text.dart';
import '../../domain/entities/booking.dart';

/// Page designed to show successful booking confirmation.
class BookingSuccessPage extends StatelessWidget {
  final Booking?
  booking; // Make nullable to handle direct navigation if any (though router protects)

  const BookingSuccessPage({super.key, this.booking});

  @override
  Widget build(BuildContext context) {
    if (booking == null) {
      // Fallback or error state if somehow navigated here without data
      return const PrimaryScaffold(
        body: Center(child: Text("No booking details found")),
      );
    }

    return PrimaryScaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle,
                color: AppColors.secondaryColor,
                size: 80,
              ),
              const SizedBox(height: 24),
              const PrimaryText(
                "Booking Confirmed!",
                fontSize: AppFont.h2,
                fontWeight: AppFontWeight.bold,
              ),
              const SizedBox(height: 8),
              const PrimaryText(
                "Your car has been booked successfully.",
                textAlign: TextAlign.center,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: 32),
              // Order Summary Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: PrimaryText(
                        "Order Summary",
                        fontSize: AppFont.large,
                        fontWeight: AppFontWeight.bold,
                      ),
                    ),
                    const Divider(height: 32),
                    _buildSummaryRow("Booking ID", booking!.id),
                    _buildSummaryRow("Customer", booking!.customerName),
                    _buildSummaryRow("Location", booking!.location),
                    _buildSummaryRow(
                      "Dates",
                      "${DateFormat.MMMd().format(booking!.startDate)} - ${DateFormat.MMMd().format(booking!.endDate)}",
                    ),
                    const Divider(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const PrimaryText(
                          "Total Paid",
                          fontWeight: AppFontWeight.bold,
                        ),
                        PrimaryText(
                          "\$${booking!.totalCost.toStringAsFixed(2)}",
                          fontWeight: AppFontWeight.bold,
                          color: AppColors.primaryColor,
                          fontSize: AppFont.large,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () {
                  context.goNamed(RouteNames.carList);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const PrimaryText(
                  "Back to Home",
                  color: AppColors.white,
                  fontSize: AppFont.body,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PrimaryText(label, color: AppColors.textSecondary),
          PrimaryText(value, fontWeight: AppFontWeight.bold),
        ],
      ),
    );
  }
}
