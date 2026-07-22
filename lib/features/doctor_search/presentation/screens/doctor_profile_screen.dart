import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/symptom_search_providers.dart';

class DoctorProfileScreen extends ConsumerWidget {
  final String name;
  final String specialty;
  final String imageUrl;
  final int fee;
  final double rating;
  final List<String> languages;
  final String experience;

  const DoctorProfileScreen({
    super.key,
    required this.name,
    required this.specialty,
    required this.imageUrl,
    required this.fee,
    required this.rating,
    required this.languages,
    required this.experience,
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
    final List<String> timeSlots = ['09:00', '09:30', '10:00', '11:00'];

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
                  // Go back button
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
                  // Centered Title
                  Text(
                    'Doctor Profile',
                    style: AppTextStyles.headlineMd.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Balanced spacing spacer
                  const SizedBox(width: 24.0),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0, bottom: 100.0), // bottom padding for sticky bar
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Profile Header Section
              Center(
                child: Column(
                  children: [
                    // Avatar Image + Verified Badge
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 128,
                          height: 128,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.surface, width: 2.0),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF1565C0).withAlpha((0.15 * 255).round()),
                                blurRadius: 20.0,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(64.0),
                            child: CachedNetworkImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                              errorWidget: (context, url, error) => const Icon(Icons.person, size: 64),
                            ),
                          ),
                        ),
                        // Verified Circle
                        Container(
                          padding: const EdgeInsets.all(4.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50), // Green verified check
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.surface, width: 2.0),
                          ),
                          child: const Icon(
                            Icons.check_circle,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0), // stack-md: 16px
                    // Doctor Name
                    Text(
                      name,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headlineLgMobile.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    // Specialty & Experience subtext
                    Text(
                      '$specialty • $experience',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMd.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 16.0), // stack-md: 16px
                    // Languages & Star Rating
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 6.0,
                      runSpacing: 6.0,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        ...languages.map((lang) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceVariant,
                              borderRadius: BorderRadius.circular(999.0),
                            ),
                            child: Text(
                              lang,
                              style: AppTextStyles.labelCaps.copyWith(
                                color: AppColors.onSurfaceVariant,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }),
                        // Rating Chip
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF8E1), // yellow tint
                            borderRadius: BorderRadius.circular(999.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.star, color: Color(0xFFF57F17), size: 14),
                              const SizedBox(width: 4.0),
                              Text(
                                rating.toStringAsFixed(1),
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: const Color(0xFFF57F17),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24.0), // stack-lg variant

              // 2. About Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: AppColors.outlineVariant),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1565C0).withAlpha((0.05 * 255).round()),
                      blurRadius: 20.0,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About',
                      style: AppTextStyles.headlineMd.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      'Dr. Mendes is a highly experienced General Practitioner specializing in travel medicine and urgent care for expatriates. She provides comprehensive, compassionate care and is adept at managing acute illnesses, chronic condition flare-ups, and general health concerns in foreign environments.',
                      style: AppTextStyles.bodySm.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24.0),

              // 3. Clinic Location Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: AppColors.outlineVariant),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1565C0).withAlpha((0.05 * 255).round()),
                      blurRadius: 20.0,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Clinic Location',
                      style: AppTextStyles.headlineMd.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on, color: AppColors.primary),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Lisbon Central Clinic',
                                style: AppTextStyles.bodyMd.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 2.0),
                              Text(
                                'Av. da Liberdade 110, 1269-046 Lisboa',
                                style: AppTextStyles.bodySm.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),
                    // Map snippet placeholder
                    Container(
                      height: 128,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: CachedNetworkImage(
                          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCW8Ux_eUU8si_DqcfKK0dHMSfOEATJWggizhuMFlK_93CjWZWIfkexVBo9-elo3CAOaZgruDfKacGN62h3sEgqK3TzcEYHfrwkSsVKHp9EJbBbOpViqwvX7VOGaHxLupRI1WSGbqOsNRQlJ3uS95lJqEEXZ9qIgcSlsPkohhCJEE2dkZHduYxQmvlykdZ4a1jNf2PrCJ-0Sc2kBlVzfW8lYwuPGti5SF2jrSChTQ6L4XbfbYgfWM9PvNUR59lb_nRuw2Ii8Dhfc2x-',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    // Buttons: Navigate / Call Clinic
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Opening Map navigation...')),
                              );
                            },
                            icon: const Icon(Icons.navigation, size: 18),
                            label: Text(
                              'Navigate',
                              style: AppTextStyles.labelCaps.copyWith(color: AppColors.primary),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(color: AppColors.primary),
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12.0),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Calling clinic phone...')),
                              );
                            },
                            icon: const Icon(Icons.call, size: 18),
                            label: Text(
                              'Call Clinic',
                              style: AppTextStyles.labelCaps.copyWith(color: AppColors.primary),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: const BorderSide(color: AppColors.primary),
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24.0),

              // 4. Availability Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Availability',
                        style: AppTextStyles.headlineMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('July & August Availability', style: TextStyle(fontWeight: FontWeight.bold)),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text('Select an extended date for your appointment:', style: TextStyle(fontSize: 13, color: AppColors.onSurfaceVariant)),
                                  const SizedBox(height: 16),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: [
                                      for (final day in ['Mon, Jul 20', 'Tue, Jul 21', 'Wed, Jul 22', 'Thu, Jul 23', 'Fri, Jul 24', 'Mon, Jul 27', 'Tue, Jul 28', 'Wed, Jul 29'])
                                        ActionChip(
                                          label: Text(day),
                                          onPressed: () {
                                            Navigator.pop(ctx);
                                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Selected date: $day')));
                                          },
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
                              ],
                            ),
                          );
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'See All',
                              style: AppTextStyles.labelCaps.copyWith(color: AppColors.secondary),
                            ),
                            const SizedBox(width: 2.0),
                            const Icon(Icons.chevron_right, color: AppColors.secondary, size: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8.0),
                  // Horizontal Date List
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
                              padding: const EdgeInsets.all(12.0),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryContainer
                                    : AppColors.surfaceContainerLowest,
                                borderRadius: BorderRadius.circular(8.0),
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.transparent
                                      : AppColors.outlineVariant,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: AppColors.primaryContainer
                                              .withAlpha((0.2 * 255).round()),
                                          blurRadius: 10.0,
                                          offset: const Offset(0, 4),
                                        )
                                      ]
                                    : null,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    d['dayName']!,
                                    style: AppTextStyles.labelCaps.copyWith(
                                      color: isSelected
                                          ? AppColors.onPrimary
                                          : AppColors.onSurfaceVariant,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4.0),
                                  Text(
                                    d['dayNo']!,
                                    style: AppTextStyles.headlineMd.copyWith(
                                      color: isSelected ? AppColors.onPrimary : AppColors.onSurface,
                                      fontSize: 24,
                                    ),
                                  ),
                                  const SizedBox(height: 4.0),
                                  Text(
                                    d['month']!.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? AppColors.onPrimary
                                          : AppColors.onSurfaceVariant,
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
                  const SizedBox(height: 16.0),
                  // Horizontal Time slots
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: timeSlots.map((time) {
                      final isSelected = selectedTime == time;
                      return GestureDetector(
                        onTap: () {
                          ref.read(selectedTimeProvider.notifier).setTime(time);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryContainer
                                : AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(8.0),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.transparent
                                  : AppColors.outlineVariant,
                            ),
                          ),
                          child: Text(
                            time,
                            style: AppTextStyles.bodySm.copyWith(
                              color: isSelected
                                  ? AppColors.onPrimary
                                  : AppColors.onSurfaceVariant,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),

              // 5. Reviews Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: AppColors.outlineVariant),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1565C0).withAlpha((0.05 * 255).round()),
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
                          'Reviews',
                          style: AppTextStyles.headlineMd.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Color(0xFFF57F17), size: 18),
                            const SizedBox(width: 4.0),
                            Text(
                              rating.toStringAsFixed(1),
                              style: AppTextStyles.bodySm.copyWith(
                                color: AppColors.onSurface,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              ' (124 reviews)',
                              style: AppTextStyles.bodySm.copyWith(
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),
                    // Review box
                    Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 0,
                            left: 0,
                            child: Icon(
                              Icons.format_quote,
                              color: AppColors.outlineVariant.withAlpha(128),
                              size: 32,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 24.0, top: 4.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '"Dr. Mendes was incredibly professional and spoke perfect English. Highly recommend for travelers."',
                                  style: AppTextStyles.bodySm.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                                const SizedBox(height: 12.0),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Sarah J.',
                                      style: AppTextStyles.labelCaps.copyWith(
                                        color: AppColors.onSurface,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '2 weeks ago',
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: AppColors.outlineVariant,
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
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      // Sticky Bottom Bar
      bottomNavigationBar: Container(
        height: 80.0,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(
            top: BorderSide(color: AppColors.surfaceVariant),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 20.0,
              offset: Offset(0, -4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    context.push(
                      Uri(
                        path: '/book-appointment',
                        queryParameters: {
                          'name': name,
                          'specialty': specialty,
                          'imageUrl': imageUrl,
                          'fee': fee.toString(),
                          'rating': rating.toString(),
                          'reviewsCount': '120',
                        },
                      ).toString(),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryContainer,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0), // rounded-xl
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    elevation: 4.0,
                  ),
                  child: Text(
                    'Book Appointment • €$fee',
                    style: AppTextStyles.headlineMd.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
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
