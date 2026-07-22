import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/navigation_provider.dart';
import '../widgets/doctor_card.dart';
import '../widgets/quick_action_tile.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeTab = ref.watch(homeTabProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            boxShadow: [
              BoxShadow(
                color: Color(0x0D000000),
                blurRadius: 4.0,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo + location icon
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      ref.read(homeTabProvider.notifier).setTab(HomeTab.home);
                    },
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: AppColors.primary,
                          size: 24,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          'NomadCare',
                          style: AppTextStyles.headlineMd.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // User Profile Avatar (switches to profile tab)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      ref.read(homeTabProvider.notifier).setTab(HomeTab.profile);
                    },
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: activeTab == HomeTab.profile ? AppColors.primary : Colors.transparent,
                          width: 2.0,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18.0),
                        child: CachedNetworkImage(
                          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBs8Yby-qYmNYiqe7ICLay7rJdYbUg1B9s7xT-Rtzsy9ssYLWoGZksLRVhBCdZ_Sj5GXGsyBxokDCTOU-1yhH9r0XK2u4UTAp3Xm8t48sA952egySGZ7-5l9FsQx7-FO3ZPy6cFjW-HTvzwdmL1znIEfQh1ghPUXwNp-Zp0g8cdMw-M0aJxQjDvmU1BCiSj2eHGGgTbeVh53uf6XBXLcLaUNyZVGQ4jg_wvl5FtrWfsOqg1onl2uV9HyVnjGGbdnXNXdabcfn12En1k',
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const CircularProgressIndicator(strokeWidth: 2),
                          errorWidget: (context, url, error) => const Icon(Icons.person),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: _buildTabBody(context, ref, activeTab),
      ),
      bottomNavigationBar: Container(
        height: 80.0,
        decoration: const BoxDecoration(
          color: AppColors.surfaceContainer,
          border: Border(
            top: BorderSide(color: AppColors.outlineVariant),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavTab(ref, HomeTab.home, Icons.home, 'Home', activeTab == HomeTab.home),
            _buildNavTab(ref, HomeTab.clinics, Icons.medical_services, 'Clinics', activeTab == HomeTab.clinics),
            _buildNavTab(ref, HomeTab.trips, Icons.flight_takeoff, 'Trips', activeTab == HomeTab.trips),
            _buildNavTab(ref, HomeTab.profile, Icons.person, 'Profile', activeTab == HomeTab.profile),
          ],
        ),
      ),
    );
  }

  // Build the body depending on the selected tab
  Widget _buildTabBody(BuildContext context, WidgetRef ref, HomeTab activeTab) {
    switch (activeTab) {
      case HomeTab.home:
        return _buildHomeDashboard(context, ref);
      case HomeTab.clinics:
        return _buildClinicsTab(context, ref);
      case HomeTab.trips:
        return _buildTripsTab(context, ref);
      case HomeTab.profile:
        return _buildProfileTab(context, ref);
    }
  }

  // TAB 1: Home Dashboard Content
  Widget _buildHomeDashboard(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Location Header
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CURRENTLY IN',
                style: AppTextStyles.labelCaps.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                'Lisbon, Portugal',
                style: AppTextStyles.headlineLgMobile.copyWith(
                  color: AppColors.primaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24.0),

          // Symptoms Search Bar
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => context.push('/symptom-search'),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(color: AppColors.outlineVariant),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF005DB7).withAlpha((0.05 * 255).round()),
                    blurRadius: 20.0,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Row(
                children: [
                  const Icon(Icons.search, color: AppColors.secondary),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Text(
                      'What symptoms are you experiencing?',
                      style: AppTextStyles.bodyMd.copyWith(
                        color: AppColors.onSurfaceVariant.withAlpha((0.7 * 255).round()),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24.0),

          // Quick Action Grid Row
          Row(
            children: [
              QuickActionTile(
                icon: Icons.person_search,
                label: 'Find Doctor',
                onTap: () => context.push('/symptom-search'),
              ),
              const SizedBox(width: 12.0),
              QuickActionTile(
                icon: Icons.medical_services,
                label: 'Clinics',
                onTap: () {
                  ref.read(homeTabProvider.notifier).setTab(HomeTab.clinics);
                },
              ),
              const SizedBox(width: 12.0),
              QuickActionTile(
                icon: Icons.local_hospital,
                label: 'Hospitals',
                onTap: () {
                  ref.read(homeTabProvider.notifier).setTab(HomeTab.clinics);
                },
              ),
              const SizedBox(width: 12.0),
              QuickActionTile(
                icon: Icons.emergency,
                label: 'Emergency',
                onTap: () => context.push('/emergency'),
                backgroundColor: AppColors.errorContainer.withAlpha(51),
                borderColor: AppColors.error.withAlpha(77),
                iconBackgroundColor: AppColors.errorContainer,
                textColor: AppColors.error,
              ),
            ],
          ),
          const SizedBox(height: 32.0),

          // Section Title: Nearby Doctors
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nearby Doctors',
                style: AppTextStyles.headlineMd.copyWith(
                  color: AppColors.onSurface,
                  fontSize: 22,
                ),
              ),
              TextButton(
                onPressed: () {
                  context.push('/doctors-near-you');
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'See All',
                  style: AppTextStyles.labelCaps.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),

          // Horizontal lists of DoctorCards
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              children: [
                DoctorCard(
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBMCOFuZOPnolmQpTIvAPjGwDOM7E-4lc1GI7BVcYnoIgmOK5mfOzGN2y-DnF3wdb27VDfOEse6RWUBoo-nhlbv4OO8jxEfc9rnZqwFPoP7eHtUj8qip_cUsTl2u0b-ffPVLTLwZl8KRzVKIOvGsxrstBl6uP8YEGp3lI3rn_bMlPgzMYQUQ6BKXz8gT45glqOtt9x16Josob_XFwDPXZOWXSyNJG84m6ZIJw_1MAa6sitvWqdfUxMaVV104pIzi_2ToDgxXAP7kpkR',
                  name: 'Dr. Sofia Mendes',
                  specialty: 'General Practitioner',
                  isVerified: true,
                  languages: const ['EN', 'PT'],
                  fee: 45,
                  distance: 1.2,
                  onTap: () {
                    context.push(
                      Uri(
                        path: '/doctor-profile',
                        queryParameters: {
                          'name': 'Dr. Sofia Mendes',
                          'specialty': 'General Practitioner',
                          'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBMCOFuZOPnolmQpTIvAPjGwDOM7E-4lc1GI7BVcYnoIgmOK5mfOzGN2y-DnF3wdb27VDfOEse6RWUBoo-nhlbv4OO8jxEfc9rnZqwFPoP7eHtUj8qip_cUsTl2u0b-ffPVLTLwZl8KRzVKIOvGsxrstBl6uP8YEGp3lI3rn_bMlPgzMYQUQ6BKXz8gT45glqOtt9x16Josob_XFwDPXZOWXSyNJG84m6ZIJw_1MAa6sitvWqdfUxMaVV104pIzi_2ToDgxXAP7kpkR',
                          'fee': '45',
                          'rating': '4.9',
                          'languages': 'EN,PT',
                          'experience': '8 years exp',
                        },
                      ).toString(),
                    );
                  },
                ),
                const SizedBox(width: 16.0),
                DoctorCard(
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDAW4uozOp7CL6jmknS2hOAlcXQsoCo49O0XO8pY_zrOdZIG09iHwn4_hxcox3dezPRboGS1vwIfdpT3v5bamm77C9q9fvffSdEXesKYD0ECanb41QrblpEEqxsXg1N4amUdAok4o-1HGorlo7aEd5k3niG5rSPU4Hcfg4wfpCATWHK0w2bCu6yqsad9p8hFBWR5xN2UlrI1BD4HiEPkzxD5vtKnoC649FzLrmvYjVKGPlm7riRW6irgpcSfHeelEn62reK14KRS4Fl',
                  name: 'Dr. João Silva',
                  specialty: 'Pediatrician',
                  isVerified: true,
                  languages: const ['EN', 'PT', 'ES'],
                  fee: 60,
                  distance: 2.5,
                  onTap: () {
                    context.push(
                      Uri(
                        path: '/doctor-profile',
                        queryParameters: {
                          'name': 'Dr. João Silva',
                          'specialty': 'Pediatrician',
                          'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDAW4uozOp7CL6jmknS2hOAlcXQsoCo49O0XO8pY_zrOdZIG09iHwn4_hxcox3dezPRboGS1vwIfdpT3v5bamm77C9q9fvffSdEXesKYD0ECanb41QrblpEEqxsXg1N4amUdAok4o-1HGorlo7aEd5k3niG5rSPU4Hcfg4wfpCATWHK0w2bCu6yqsad9p8hFBWR5xN2UlrI1BD4HiEPkzxD5vtKnoC649FzLrmvYjVKGPlm7riRW6irgpcSfHeelEn62reK14KRS4Fl',
                          'fee': '60',
                          'rating': '4.8',
                          'languages': 'EN,PT,ES',
                          'experience': '10 years exp',
                        },
                      ).toString(),
                    );
                  },
                ),
                const SizedBox(width: 16.0),
                DoctorCard(
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBZPShz-MOrJN1KTYvgKFV6odgeBjyVCFF8qKXIpWzYA3x7PxYPf3KbUy-hsn5y4Zyk3bQKgb2qpEFVkcqYQpUXjY-XL-HwtkChT6ZFu7yK9MKFo0FFZ6ARGDkCKN5qAvRR6TzmHM8NKvAe7-kVqVqHX5zWcJwleNZS9Jqiisu8CKedqlcxe6Lx2lTLVLRFFZGfvsE2duyjo79CU5hq1RTdcg-Fx0iDwUzURV4RssG7JkQZyzqR5NkV9YKK7SYsFdAkALm5ErwvaQRJ',
                  name: 'Dr. Elena Costa',
                  specialty: 'Dermatologist',
                  isVerified: true,
                  languages: const ['EN', 'PT'],
                  fee: 55,
                  distance: 3.1,
                  onTap: () {
                    context.push(
                      Uri(
                        path: '/doctor-profile',
                        queryParameters: {
                          'name': 'Dr. Elena Costa',
                          'specialty': 'Dermatologist',
                          'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBZPShz-MOrJN1KTYvgKFV6odgeBjyVCFF8qKXIpWzYA3x7PxYPf3KbUy-hsn5y4Zyk3bQKgb2qpEFVkcqYQpUXjY-XL-HwtkChT6ZFu7yK9MKFo0FFZ6ARGDkCKN5qAvRR6TzmHM8NKvAe7-kVqVqHX5zWcJwleNZS9Jqiisu8CKedqlcxe6Lx2lTLVLRFFZGfvsE2duyjo79CU5hq1RTdcg-Fx0iDwUzURV4RssG7JkQZyzqR5NkV9YKK7SYsFdAkALm5ErwvaQRJ',
                          'fee': '55',
                          'rating': '4.9',
                          'languages': 'EN,PT',
                          'experience': '6 years exp',
                        },
                      ).toString(),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB 2: Clinics Directory Tab content
  Widget _buildClinicsTab(BuildContext context, WidgetRef ref) {
    final clinics = [
      {'name': 'Lisbon Central Clinic', 'type': 'Multi-specialty Clinic', 'rating': '4.8 (124 reviews)', 'dist': '1.2 km', 'address': 'Rua Garrett 12, Lisbon'},
      {'name': 'British Hospital Lisbon', 'type': 'Emergency Facility & Hospital', 'rating': '4.7 (310 reviews)', 'dist': '3.5 km', 'address': 'Rua Tomás de Anunciação 4, Lisbon'},
      {'name': 'St. Louis Clinic', 'type': 'Eye Clinic & General Health', 'rating': '4.9 (85 reviews)', 'dist': '2.1 km', 'address': 'Bairro Alto, Lisbon'},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Clinics & Hospitals',
            style: AppTextStyles.headlineMd.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 16.0),

          // Clinic Search Bar
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7FA),
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: AppColors.outlineVariant),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppColors.outline),
                const SizedBox(width: 12.0),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search clinics, labs or medical services...',
                      hintStyle: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant.withAlpha(150)),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 16.0),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24.0),

          // List of Mock Clinics
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: clinics.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16.0),
            itemBuilder: (context, index) {
              final c = clinics[index];
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  context.push(
                    Uri(
                      path: '/doctor-profile',
                      queryParameters: {
                        'name': c['name']!,
                        'specialty': c['type']!,
                        'imageUrl': 'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&q=80&w=400',
                        'fee': '75',
                        'rating': c['rating']!.split(' ')[0],
                        'languages': 'EN,PT',
                        'experience': 'Facility details',
                      },
                    ).toString(),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer.withAlpha(25),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: const Icon(Icons.medical_services, color: AppColors.primaryContainer, size: 28),
                      ),
                      const SizedBox(width: 16.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c['name']!, style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.bold)),
                            Text(c['type']!, style: AppTextStyles.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                            const SizedBox(height: 4.0),
                            Wrap(
                              spacing: 8.0,
                              runSpacing: 4.0,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.star, size: 14, color: Colors.amber),
                                    const SizedBox(width: 2.0),
                                    Text(c['rating']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.location_on_outlined, size: 14, color: AppColors.onSurfaceVariant),
                                    const SizedBox(width: 2.0),
                                    Text(c['dist']!, style: const TextStyle(fontSize: 12)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // TAB 3: Trips & Appointments Tab Content
  Widget _buildTripsTab(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(bookingsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Appointments',
            style: AppTextStyles.headlineMd.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 16.0),

          // If no appointments show empty placeholder
          if (bookings.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 64, color: AppColors.outlineVariant),
                    const SizedBox(height: 16.0),
                    Text(
                      'No Active Appointments',
                      style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      'Need care? Find medical specialists near your travels.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodySm.copyWith(color: AppColors.onSurfaceVariant),
                    ),
                    const SizedBox(height: 24.0),
                    ElevatedButton(
                      onPressed: () {
                        ref.read(homeTabProvider.notifier).setTab(HomeTab.home);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryContainer,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Search Doctors', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: ListView.separated(
                itemCount: bookings.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16.0),
                itemBuilder: (context, index) {
                  final b = bookings[index];
                  return Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: AppColors.surfaceVariant,
                              radius: 20,
                              child: Icon(Icons.person, color: AppColors.onSurfaceVariant),
                            ),
                            const SizedBox(width: 12.0),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(b.doctorName, style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.bold)),
                                Text(b.specialty, style: AppTextStyles.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                        Wrap(
                          spacing: 12.0,
                          runSpacing: 4.0,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.calendar_today, size: 16, color: AppColors.primary),
                                const SizedBox(width: 6.0),
                                Text(b.date, style: const TextStyle(fontWeight: FontWeight.w600)),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.access_time, size: 16, color: AppColors.primary),
                                const SizedBox(width: 6.0),
                                Text(b.time, style: const TextStyle(fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12.0),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 16, color: AppColors.onSurfaceVariant),
                            const SizedBox(width: 8.0),
                            Flexible(
                              child: Text(
                                b.clinicName,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: AppColors.onSurfaceVariant),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                        // Cancel booking action button
                        Wrap(
                          alignment: WrapAlignment.end,
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                context.push(
                                  Uri(
                                    path: '/rate-visit',
                                    queryParameters: {
                                      'name': b.doctorName,
                                      'imageUrl': b.doctorName.contains('Chen')
                                          ? 'https://lh3.googleusercontent.com/aida-public/AB6AXuD5d5hXIeZy5RODKqn2v4H5ZL1WG8IkXDHx9IXwBABwe6LZf4b0WtMv1S44jt6AK6pne160DMITAKkTG4JfEakK2SZoWZo3egWbkK3E-tmaRzepN-dGATFi6AvxnpM-nCfW3mtars1l76UjmEb86pwvdIwmWkdKwrEryU054IQ_xjKMVgkPGIENWDonfMj2rZT7M9FqGKnCmIMzoOCwHjIrdOBSl1NUGlgZtcV_vJJZ-tlxdu02oCG0QHeByQPMhWyzsDFox9VWpGgS'
                                          : 'https://lh3.googleusercontent.com/aida-public/AB6AXuCkxIsXq-1TN9giuaKJDPTFPC7f6LLvg1WMtpleZxDwHcrhzFtHwMi8I8CTrNePEjVkkfTramP3lSsHd6s5J6hrNfvKYGWacaqGPy4aF6Wn-lp2bpedkBe3hEujwqN5C2rOAIJojg4_qMjUGHTQSd0rZZOBvjhzK6Q-Zmwh_Wf_i7BYS0rKoDU5lKnCbGTNX7nXrIklON4XDoLJAlWKEv_RFzm0Ol8A7EFMSFl4fGotoW3O-hrmpxTr8ip_D9Us7Xq_c3vF4OmlP_ez',
                                    },
                                  ).toString(),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryContainer,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Rate Visit'),
                            ),
                            OutlinedButton(
                              onPressed: () {
                                // Remove appointment from state
                                ref.read(bookingsProvider.notifier).removeBooking(index);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Appointment successfully cancelled.'),
                                    backgroundColor: AppColors.onSurface,
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppColors.error),
                                foregroundColor: AppColors.error,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Cancel Booking'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  // TAB 4: User Profile Tab Content
  Widget _buildProfileTab(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
      child: Center(
        child: Column(
          children: [
            // Profile photo
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.outlineVariant, width: 2.0),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(48.0),
                child: CachedNetworkImage(
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBs8Yby-qYmNYiqe7ICLay7rJdYbUg1B9s7xT-Rtzsy9ssYLWoGZksLRVhBCdZ_Sj5GXGsyBxokDCTOU-1yhH9r0XK2u4UTAp3Xm8t48sA952egySGZ7-5l9FsQx7-FO3ZPy6cFjW-HTvzwdmL1znIEfQh1ghPUXwNp-Zp0g8cdMw-M0aJxQjDvmU1BCiSj2eHGGgTbeVh53uf6XBXLcLaUNyZVGQ4jg_wvl5FtrWfsOqg1onl2uV9HyVnjGGbdnXNXdabcfn12En1k',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            
            // Name & Email
            Text('Alex Mercer', style: AppTextStyles.headlineLgMobile.copyWith(color: AppColors.onSurface)),
            Text('alex.mercer@traveler.com', style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
            const SizedBox(height: 24.0),

            // Health Insurance Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              decoration: BoxDecoration(
                color: AppColors.secondary.withAlpha(26), // 10% opacity
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(color: AppColors.secondary.withAlpha(51)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.shield_outlined, color: AppColors.secondary),
                  const SizedBox(width: 12.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Travel Insurance Card', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
                      Text('Active (EU Coverage)', style: AppTextStyles.bodySm.copyWith(color: AppColors.secondary, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32.0),

            // Profile Settings List
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Column(
                children: [
                  _buildProfileItem(
                    Icons.person_outline,
                    'Personal Details',
                    onTap: () => _showPersonalDetailsModal(context),
                  ),
                  const Divider(color: AppColors.outlineVariant, height: 1),
                  _buildProfileItem(
                    Icons.translate,
                    'Medical Translator (Translate)',
                    onTap: () => context.push('/translate'),
                  ),
                  const Divider(color: AppColors.outlineVariant, height: 1),
                  _buildProfileItem(
                    Icons.history_edu,
                    'Medical History & Files',
                    onTap: () => _showMedicalHistoryModal(context),
                  ),
                  const Divider(color: AppColors.outlineVariant, height: 1),
                  _buildProfileItem(
                    Icons.payment,
                    'Saved Payment Cards',
                    onTap: () => _showPaymentCardsModal(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24.0),
            // Administrative Console Section Header
            Padding(
              padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
              child: Text(
                'ADMINISTRATIVE CONSOLE',
                style: AppTextStyles.labelCaps.copyWith(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(
                  color: AppColors.primary.withAlpha(51),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withAlpha(13),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileItem(
                    Icons.verified_user_outlined,
                    'Verification Queue',
                    onTap: () => context.push('/admin-verification'),
                  ),
                  const Divider(color: AppColors.outlineVariant, height: 1),
                  _buildProfileItem(
                    Icons.receipt_long_outlined,
                    'Pricing & Billing Audit',
                    onTap: () => context.push('/pricing-audit'),
                  ),
                  const Divider(color: AppColors.outlineVariant, height: 1),
                  _buildProfileItem(
                    Icons.security_outlined,
                    'Fraud Detection Engine',
                    onTap: () => context.push('/fraud-detection'),
                  ),
                  const Divider(color: AppColors.outlineVariant, height: 1),
                  _buildProfileItem(
                    Icons.flag_outlined,
                    'User Reports & Escalations',
                    onTap: () => context.push('/user-reports'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32.0),

            // Standard Logout button (Rounded-rect shape, padding vertical 16)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Reset tab notifier state back to home index
                  ref.read(homeTabProvider.notifier).setTab(HomeTab.home);
                  // Redirect back to login route
                  context.go('/login');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text(
                  'Log Out',
                  style: AppTextStyles.headlineMd.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPersonalDetailsModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Personal Details', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Full Name: Alex Mercer'),
            SizedBox(height: 8),
            Text('Email: alex.mercer@traveler.com'),
            SizedBox(height: 8),
            Text('Passport Country: United States'),
            SizedBox(height: 8),
            Text('Emergency Contact: +1 (555) 019-2834'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  void _showMedicalHistoryModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Medical History & Files', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('• Blood Type: O+'),
            SizedBox(height: 8),
            Text('• Allergies: Penicillin, Peanuts'),
            SizedBox(height: 8),
            Text('• Chronic Conditions: None'),
            SizedBox(height: 8),
            Text('• Last Vaccination: Yellow Fever (2024)'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  void _showPaymentCardsModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Saved Payment Cards', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.credit_card, color: AppColors.primary),
              title: const Text('Visa •••• 4242'),
              subtitle: const Text('Expires 12/28 • Default'),
            ),
            ListTile(
              leading: const Icon(Icons.credit_card, color: AppColors.secondary),
              title: const Text('Mastercard •••• 8819'),
              subtitle: const Text('Expires 09/27'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.onSurfaceVariant),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.outline),
      onTap: onTap,
    );
  }

  // Helper widget to construct customized tab buttons
  Widget _buildNavTab(
    WidgetRef ref,
    HomeTab tab,
    IconData icon,
    String label,
    bool isActive,
  ) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        ref.read(homeTabProvider.notifier).setTab(tab);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.onPrimary : AppColors.onSurfaceVariant,
              size: 24,
            ),
            const SizedBox(height: 2.0),
            Text(
              label,
              style: AppTextStyles.labelCaps.copyWith(
                color: isActive ? AppColors.onPrimary : AppColors.onSurfaceVariant,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
