import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../home/presentation/providers/navigation_provider.dart';
import '../providers/symptom_search_providers.dart';

class BookAppointmentScreen extends ConsumerWidget {
  final String name;
  final String specialty;
  final String imageUrl;
  final int fee;
  final double rating;
  final int reviewsCount;

  const BookAppointmentScreen({
    super.key,
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.fee,
    required this.rating,
    required this.reviewsCount,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final selectedTime = ref.watch(selectedTimeProvider);

    // Mock date list for selection row
    final List<Map<String, String>> dates = [
      {'dayName': 'Mon', 'dayNo': '12', 'month': 'Aug'},
      {'dayName': 'Tue', 'dayNo': '13', 'month': 'Aug'},
      {'dayName': 'Wed', 'dayNo': '14', 'month': 'Aug'},
      {'dayName': 'Thu', 'dayNo': '15', 'month': 'Aug'},
    ];

    // Mock time slots list for selection row
    final List<String> timeSlots = ['09:00', '09:30', '10:00', '10:30', '11:00', '11:30'];

    // Dynamic fee calculation
    final double platformFee = 2.50;
    final double totalFee = fee + platformFee;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          color: AppColors.surface,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Arrow Button
                  GestureDetector(
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/home');
                      }
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      color: AppColors.primary,
                      size: 24,
                    ),
                  ),
                  // Centered Page Title
                  Text(
                    'Book Appointment',
                    style: AppTextStyles.headlineMd.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Spacer for balance
                  const SizedBox(width: 24.0),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Doctor Info Snippet (Context card)
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.outlineVariant),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha((0.05 * 255).round()),
                            blurRadius: 20.0,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Profile Photo
                          Container(
                            width: 64,
                            height: 64,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.surfaceVariant,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(32.0),
                              child: CachedNetworkImage(
                                imageUrl: imageUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                                errorWidget: (context, url, error) => const Icon(Icons.person, size: 32),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          // Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: AppTextStyles.bodyLg.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  specialty,
                                  style: AppTextStyles.bodySm.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 4.0),
                                Wrap(
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    const Icon(Icons.star, color: AppColors.secondary, size: 16),
                                    const SizedBox(width: 4.0),
                                    Text(
                                      '${rating.toStringAsFixed(1)} ($reviewsCount reviews)',
                                      style: AppTextStyles.labelCaps.copyWith(
                                        color: AppColors.onSurface,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24.0),

                    // 2. Select Date Section
                    Text(
                      'Select Date',
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      child: Row(
                        children: dates.map((d) {
                          final dateStr = '${d['dayName']} ${d['dayNo']} ${d['month']}';
                          final isSelected = selectedDate == dateStr;

                          return Padding(
                            padding: const EdgeInsets.only(right: 12.0),
                            child: GestureDetector(
                              onTap: () {
                                ref.read(selectedDateProvider.notifier).setDate(dateStr);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 80,
                                padding: const EdgeInsets.symmetric(vertical: 14.0),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryContainer
                                      : AppColors.surfaceContainerLowest,
                                  borderRadius: BorderRadius.circular(12.0),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.transparent
                                        : AppColors.outlineVariant,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Colors.black.withAlpha((0.15 * 255).round()),
                                            blurRadius: 30.0,
                                            offset: const Offset(0, 8),
                                          )
                                        ]
                                      : [
                                          BoxShadow(
                                            color: Colors.black.withAlpha((0.05 * 255).round()),
                                            blurRadius: 20.0,
                                            offset: const Offset(0, 4),
                                          )
                                        ],
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      d['dayName']!.toUpperCase(),
                                      style: AppTextStyles.labelCaps.copyWith(
                                        color: isSelected
                                            ? AppColors.onPrimary.withAlpha(200)
                                            : AppColors.onSurfaceVariant,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6.0),
                                    Text(
                                      d['dayNo']!,
                                      style: AppTextStyles.headlineLgMobile.copyWith(
                                        color: isSelected ? AppColors.onPrimary : AppColors.onSurface,
                                      ),
                                    ),
                                    const SizedBox(height: 6.0),
                                    Text(
                                      d['month']!.toUpperCase(),
                                      style: AppTextStyles.labelCaps.copyWith(
                                        color: isSelected
                                            ? AppColors.onPrimary.withAlpha(200)
                                            : AppColors.onSurfaceVariant,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 24.0),

                    // 3. Select Time Section
                    Text(
                      'Select Time',
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 2.2,
                        crossAxisSpacing: 12.0,
                        mainAxisSpacing: 12.0,
                      ),
                      itemCount: timeSlots.length,
                      itemBuilder: (context, index) {
                        final time = timeSlots[index];
                        final isSelected = selectedTime == time;
                        final isDisabled = time == '11:30'; // Greyed out in mock

                        return GestureDetector(
                          onTap: isDisabled
                              ? null
                              : () {
                                  ref.read(selectedTimeProvider.notifier).setTime(time);
                                },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isDisabled
                                  ? AppColors.surfaceContainerLowest.withAlpha(128)
                                  : (isSelected
                                      ? AppColors.primaryContainer
                                      : AppColors.surfaceContainerLowest),
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(
                                color: isSelected
                                    ? Colors.transparent
                                    : AppColors.outlineVariant,
                                width: isSelected ? 2.0 : 1.0,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha((0.05 * 255).round()),
                                  blurRadius: 20.0,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Text(
                              time,
                              style: AppTextStyles.bodyMd.copyWith(
                                color: isDisabled
                                    ? AppColors.onSurface.withAlpha(128)
                                    : (isSelected
                                        ? AppColors.onPrimary
                                        : AppColors.onSurface),
                                fontWeight: isSelected || isDisabled
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32.0),

                    // 4. Payment Details Section
                    Text(
                      'Payment Details',
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.outlineVariant),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha((0.05 * 255).round()),
                            blurRadius: 20.0,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Consultation Fee',
                                style: AppTextStyles.bodySm.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                '€${fee.toStringAsFixed(2)}',
                                style: AppTextStyles.bodySm.copyWith(
                                  color: AppColors.onSurface,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Platform Fee',
                                style: AppTextStyles.bodySm.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                '€${platformFee.toStringAsFixed(2)}',
                                style: AppTextStyles.bodySm.copyWith(
                                  color: AppColors.onSurface,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16.0),
                          const Divider(color: AppColors.outlineVariant, height: 1.0),
                          const SizedBox(height: 16.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total',
                                style: AppTextStyles.bodyMd.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              Text(
                                '€${totalFee.toStringAsFixed(2)}',
                                style: AppTextStyles.headlineMd.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // 5. Fixed Bottom Action Bar
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: AppColors.outlineVariant),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0D000000),
                    blurRadius: 20.0,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 56.0, // h-14
                  child: ElevatedButton(
                    onPressed: () {
                      final newBooking = BookingData(
                        doctorName: name,
                        specialty: specialty,
                        date: selectedDate,
                        time: selectedTime,
                        clinicName: 'Lisbon Central Clinic',
                      );

                      ref.read(bookingsProvider.notifier).addBooking(newBooking);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Booking confirmed successfully with $name!'),
                          backgroundColor: AppColors.primaryContainer,
                        ),
                      );

                      // Redirect user back to home base on the Trips tab
                      ref.read(homeTabProvider.notifier).setTab(HomeTab.trips);
                      context.go('/home');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      elevation: 4.0,
                    ),
                    child: Text(
                      'Confirm Booking',
                      style: AppTextStyles.bodyLg.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
