import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../home/presentation/providers/navigation_provider.dart';

class DoctorsNearYouScreen extends ConsumerWidget {
  const DoctorsNearYouScreen({super.key});

  // Reusable card builder matching Screen 9
  Widget _buildDoctorListItem(
    BuildContext context,
    WidgetRef ref, {
    required String name,
    required String specialty,
    required double rating,
    required int reviewsCount,
    required String imageUrl,
    required List<String> languages,
    required int fee,
  }) {
    return GestureDetector(
      onTap: () {
        context.push(
          Uri(
            path: '/doctor-profile',
            queryParameters: {
              'name': name,
              'specialty': specialty,
              'imageUrl': imageUrl,
              'fee': fee.toString(),
              'rating': rating.toString(),
              'languages': languages.join(','),
              'experience': name.contains('Weber') ? '12 years exp' : (name.contains('Khan') ? '15 years exp' : '8 years exp'),
            },
          ).toString(),
        );
      },
      child: Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(8.0), // rounded-lg
        border: Border.all(color: AppColors.outlineVariant.withAlpha((0.2 * 255).round())),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF004D99).withAlpha((0.1 * 255).round()), // ambient-shadow-surface
            blurRadius: 20.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Photo
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.surfaceContainer,
                    width: 2.0,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32.0),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    errorWidget: (context, url, error) => const Icon(Icons.person),
                  ),
                ),
              ),
              const SizedBox(width: 16.0),
              // Name, Specialty, Verification, Rating
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: AppTextStyles.headlineMd.copyWith(
                              fontSize: 18,
                              color: AppColors.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        // Verified badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
                          decoration: BoxDecoration(
                            color: AppColors.secondary.withAlpha(26), // secondary-container/20
                            borderRadius: BorderRadius.circular(999.0),
                          ),
                          child: const Icon(
                            Icons.verified,
                            size: 14,
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      specialty,
                      style: AppTextStyles.bodySm.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    // Rating & Reviews Count
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Icon(
                          Icons.star,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          '$rating ',
                          style: AppTextStyles.bodySm.copyWith(
                            color: AppColors.onSurfaceVariant,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '($reviewsCount reviews)',
                          style: AppTextStyles.bodySm.copyWith(
                            color: AppColors.outline,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),

          // Languages Spoken Chips
          Wrap(
            spacing: 8.0,
            children: languages.map((lang) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(999.0), // rounded-full
                  border: Border.all(
                    color: AppColors.outlineVariant.withAlpha((0.3 * 255).round()),
                  ),
                ),
                child: Text(
                  lang,
                  style: AppTextStyles.labelCaps.copyWith(
                    color: AppColors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16.0),

          // Divider
          Divider(
            color: AppColors.outlineVariant.withAlpha((0.2 * 255).round()),
            height: 1.0,
            thickness: 1.0,
          ),
          const SizedBox(height: 16.0),

          // Bottom Section: Fees & Action Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Consultation Fee
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CONSULTATION',
                      style: AppTextStyles.labelCaps.copyWith(
                        color: AppColors.outline,
                        fontSize: 10,
                        letterSpacing: 0.05 * 10,
                      ),
                    ),
                    const SizedBox(height: 2.0),
                    Text(
                      '€$fee',
                      style: AppTextStyles.headlineMd.copyWith(
                        fontSize: 20,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8.0),
              // Book Appointment Button
              ElevatedButton(
                onPressed: () {
                  final newBooking = BookingData(
                    doctorName: name,
                    specialty: specialty,
                    date: 'Tomorrow, July 7',
                    time: '4:00 PM',
                    clinicName: 'Lisbon Central Clinic',
                  );

                  ref.read(bookingsProvider.notifier).addBooking(newBooking);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Appointment successfully booked with $name!'),
                      backgroundColor: AppColors.primaryContainer,
                    ),
                  );

                  // Switch active tab to Trips and go back to home base
                  ref.read(homeTabProvider.notifier).setTab(HomeTab.trips);
                  context.go('/home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text(
                  'Book Appointment',
                  style: AppTextStyles.labelCaps.copyWith(
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                    'Doctors Near You',
                    style: AppTextStyles.headlineMd.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Layout balance spacer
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
            // Horizontal Filter bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.outlineVariant.withAlpha((0.3 * 255).round()),
                  ),
                ),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  children: ['Specialty', 'Language', 'Distance', 'Price Range'].map((filter) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(999.0),
                          border: Border.all(color: AppColors.outlineVariant),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              filter,
                              style: AppTextStyles.labelCaps.copyWith(
                                color: AppColors.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4.0),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              size: 16,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            
            // Scrollable List
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildDoctorListItem(
                    context,
                    ref,
                    name: 'Dr. Elena Santos',
                    specialty: 'Pediatrician',
                    rating: 4.9,
                    reviewsCount: 120,
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAmHVQ7009vTTBtwGBQbMX4dWybjE72gNTlAALIhLvT1YBj2zRmmkobRqkASKApwiie9IWbdwr2M2-ciLM16FmkCn7RUWbgCxn-IDUDp-vUSqoDpE4DKynA2KDTiTwQsSytsd6PdPgGuZVtPOSSQ5FyTENAFsjw5wg9giOCt_bRIFm9DmaEHOcfVCviqBmONfsIiZ4KxpBaxa3lRmYnkyl2HTkDBsCAZVq_fPLZpEvD7jamLZ1jX9Cq5JA4x-8wcRFb5ChAHgleLh_z',
                    languages: const ['EN', 'ES'],
                    fee: 55,
                  ),
                  const SizedBox(height: 16.0),
                  _buildDoctorListItem(
                    context,
                    ref,
                    name: 'Dr. Marcus Weber',
                    specialty: 'General Practitioner',
                    rating: 4.8,
                    reviewsCount: 85,
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCXvhH3644jtpbzYGtOfqfJMSbRPTA3QgpOO9B7qmVjIW6PvO7BxQn_Y_1yoBoDFDnlumiDI6Kf-q_BRFAK6g2mdwe6fN2pYaIlwJhvGUF_10GfQ8YpxNks9NqaS2zOryEt7xgoNcD3BnjMNIsCQgKE5GE18bSA1HMuJCi_zLMgFU7p2M0X267GbfNuORs0NMcappSxV172o_DzZb8eeoJXFFrGm2Qk2zg_3HillD40Q5B789I4NBke5J04hqmJFQKc3e5fDU04RYgr',
                    languages: const ['EN', 'DE'],
                    fee: 45,
                  ),
                  const SizedBox(height: 16.0),
                  _buildDoctorListItem(
                    context,
                    ref,
                    name: 'Dr. Aisha Khan',
                    specialty: 'Cardiologist',
                    rating: 5.0,
                    reviewsCount: 42,
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCbxDD-LQsE5DZqiino7FUqZiayDHE1f6gaIK_P3wfRD9t-CCpWD8gqazCAIMqTWnCdYWnThm4hBlQ48_GKQQnVsrjGEZOQWHexJBGdBnSKSEpBcLojBjxuiaEoLV3ddQkx8w0qKNUluCyj6w5ISeUYfehhkfLb8uc9xClgffMw0SXijIa8yc5njxdhrd0hpoa7d5rZsr_NhlEVTUnmTtQe-OzUT9XOLgHVnJeTUKJRPAJ2Oup1xVQCjDY8kWHVJBzBDgZXwLLHWzrw',
                    languages: const ['EN', 'FR', 'AR'],
                    fee: 90,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
