import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class PricingAuditScreen extends StatefulWidget {
  const PricingAuditScreen({super.key});

  @override
  State<PricingAuditScreen> createState() => _PricingAuditScreenState();
}

class _PricingAuditScreenState extends State<PricingAuditScreen> {
  String _activeFilter = 'All Audits';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // matches body bg #F5F7FA
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(
              bottom: BorderSide(color: AppColors.outlineVariant),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // Go Back Arrow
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
                      const SizedBox(width: 16.0),
                      Text(
                        'Language Verification', // matches title in mockup image
                        style: AppTextStyles.headlineMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Filter list button
                  IconButton(
                    icon: const Icon(Icons.filter_list, color: AppColors.primary),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Filter options coming soon...')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Search Bar
              TextField(
                controller: _searchController,
                style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurface),
                decoration: InputDecoration(
                  hintText: 'Search clinics or doctors...',
                  hintStyle: AppTextStyles.bodyMd.copyWith(color: AppColors.outline),
                  prefixIcon: const Icon(Icons.search, color: AppColors.secondary),
                  filled: true,
                  fillColor: AppColors.surfaceContainerLowest,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: const BorderSide(color: AppColors.outline),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: const BorderSide(color: AppColors.primary, width: 2.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: const BorderSide(color: AppColors.outlineVariant),
                  ),
                ),
              ),
              const SizedBox(height: 12.0),

              // 2. Quick Filters row
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildFilterChip('All Audits'),
                    _buildFilterChip('Flagged'),
                    _buildFilterChip('High Variance'),
                    _buildFilterChip('Seoul'),
                  ],
                ),
              ),
              const SizedBox(height: 24.0),

              // 3. Audit Feed List
              Column(
                children: [
                  // Card 1: High Variance Flagged
                  _buildAuditCard(
                    doctorName: 'Dr. Ji-won Park',
                    clinicName: 'Gangnam Medical Plaza',
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCsuB-bEKwtLYueen3nx9U8wncxDhC0zer8SYmT5DKxHTEOHIOLrwKMiMdRL8LFzfCtsrDidM8jn859PelogwHJ93cp1U7Sn2_eqcI168pgsS2KzuMc174cOj3on6trZ2D_wmiW1xNeWbxs6tePShRrjYUa0lqMRKtuwlKiOfHTMBrV0R6wbq5jjxMc8iFW3cBvg50tj-3dQXqMA9dTdcWAy2ZAKCDDAvndaSi3112XZQ-5dXOMJG2dT0Wt6aeNR53Zyb_dXK0oJmx7',
                    statusText: 'FLAGGED',
                    statusBgColor: AppColors.errorContainer,
                    statusTextColor: AppColors.onErrorContainer,
                    listedPrice: 1250,
                    marketAvg: 890,
                    variancePct: 40,
                    isFlagged: true,
                  ),
                  const SizedBox(height: 16.0),

                  // Card 2: Neutral / Stable
                  _buildAuditCard(
                    doctorName: 'Dr. Ahmed Hassan',
                    clinicName: 'Cairo Intl Clinic',
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBeE3aBCxXX4YtFR-JutMDUg-rKUSV6hKvbxEEFplCv9rBvqcwKbMWIA8DVKR10Zn5bYP0WuefNCAV-LLE4wHZbZ9S-rck3YENKHiRVDe65OrKAe5S_W2fJ_5KIKrP3Z9QOSCBpqk_Riho2GpC1H3B9Z69bJ1ijs2DtFcgHEXhISa84Y12FjaMaVLJOaONVIJevtufJWfsEM0chZVH4W40W0mENLhRjg9wBlvLvXaJ5JAQxYpbc-fyNsCLXKcBk_DWsIfL9HwdVrkrp',
                    statusText: 'STABLE',
                    statusBgColor: AppColors.secondaryContainer,
                    statusTextColor: AppColors.onSecondaryContainer,
                    listedPrice: 420,
                    marketAvg: 415,
                    variancePct: 1,
                    isFlagged: false,
                  ),
                  const SizedBox(height: 16.0),

                  // Card 3: Pending
                  _buildPendingCard(
                    clinicName: 'Shibuya Heart Center',
                    locationName: 'Tokyo, Japan',
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAtwOQ84RzWMSSQzIUepUtSZcxwsdJN1HkE7MMx5yabXk7vGLv1zaFIW_0Bc3cXWLvVm0APjEtin0Oeuek3mALTidp-lELLOBlprWiT5f3zYGbWTyRxr3Lgwu_nMsxVlEtU8wHMJ0yGsUcpSYEuBfJztz6RBGHnJjY6SI09ztPBoL2_2Wi10SR_Yo-4LDsTRF_1Ybp5VVdQuu2pG8QoJvGekGjupvINk6G39HV1pO10ICIC9OA51l9vfn9h_DGzsIiURI-3naG6X5ba',
                  ),
                ],
              ),
              const SizedBox(height: 24.0),

              // 4. Stats Overview Row
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 100,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withAlpha(51),
                            blurRadius: 10.0,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -10,
                            bottom: -10,
                            child: Icon(
                              Icons.verified_user,
                              size: 72,
                              color: Colors.white.withAlpha(51),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'VERIFIED TODAY',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: Colors.white.withAlpha(204),
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                '24',
                                style: AppTextStyles.headlineLg.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    child: Container(
                      height: 100,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.secondary.withAlpha(51),
                            blurRadius: 10.0,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -10,
                            bottom: -10,
                            child: Icon(
                              Icons.error,
                              size: 72,
                              color: Colors.white.withAlpha(51),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'FLAGS',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: Colors.white.withAlpha(204),
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                '07',
                                style: AppTextStyles.headlineLg.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      // bottom navbar aligned to admin console standard layout shell
      bottomNavigationBar: Container(
        height: 80.0,
        decoration: const BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          border: Border(
            top: BorderSide(color: AppColors.outlineVariant),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildAdminNavTab(
              icon: Icons.verified_user,
              label: 'Requests',
              isActive: true,
              onTap: () {},
            ),
            _buildAdminNavTab(
              icon: Icons.person_search,
              label: 'Doctors',
              isActive: false,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Doctors directory coming soon...')),
                );
              },
            ),
            _buildAdminNavTab(
              icon: Icons.local_hospital,
              label: 'Clinics',
              isActive: false,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Clinics directory coming soon...')),
                );
              },
            ),
            _buildAdminNavTab(
              icon: Icons.settings,
              label: 'Settings',
              isActive: false,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Admin settings coming soon...')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final bool isActive = _activeFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _activeFilter = label;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryContainer : AppColors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(999.0),
          ),
          child: Center(
            child: Text(
              label,
              style: AppTextStyles.labelCaps.copyWith(
                color: isActive ? Colors.white : AppColors.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAuditCard({
    required String doctorName,
    required String clinicName,
    required String imageUrl,
    required String statusText,
    required Color statusBgColor,
    required Color statusTextColor,
    required int listedPrice,
    required int marketAvg,
    required int variancePct,
    required bool isFlagged,
  }) {
    return Container(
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
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) => const Icon(Icons.person, size: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doctorName,
                        style: AppTextStyles.bodyLg.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2.0),
                      Text(
                        clinicName,
                        style: AppTextStyles.bodySm.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(999.0),
                ),
                child: Text(
                  statusText,
                  style: AppTextStyles.labelCaps.copyWith(
                    color: statusTextColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),

          // Pricing Grid
          Container(
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: AppColors.outlineVariant.withAlpha(77)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LISTED PRICE',
                      style: AppTextStyles.labelCaps.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      '\$$listedPrice',
                      style: AppTextStyles.headlineMd.copyWith(
                        color: isFlagged ? AppColors.error : AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'MARKET AVG',
                      style: AppTextStyles.labelCaps.copyWith(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      '\$$marketAvg',
                      style: AppTextStyles.headlineMd.copyWith(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16.0),

          // Variance action row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    isFlagged ? Icons.trending_up : Icons.check_circle,
                    color: isFlagged ? AppColors.error : AppColors.onSecondaryContainer,
                    size: 18,
                  ),
                  const SizedBox(width: 6.0),
                  Text(
                    isFlagged ? '$variancePct% Variance' : 'Matched',
                    style: AppTextStyles.bodySm.copyWith(
                      color: isFlagged ? AppColors.error : AppColors.onSecondaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  if (isFlagged) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Reviewing pricing anomalies for $doctorName...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Loading pricing history for $doctorName...'),
                        backgroundColor: AppColors.secondary,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFlagged ? AppColors.primary : Colors.transparent,
                  foregroundColor: isFlagged ? Colors.white : AppColors.primary,
                  elevation: isFlagged ? 2.0 : 0.0,
                  side: isFlagged ? BorderSide.none : const BorderSide(color: AppColors.primary),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text(
                  isFlagged ? 'Review Pricing' : 'View History',
                  style: AppTextStyles.labelCaps.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isFlagged ? Colors.white : AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPendingCard({
    required String clinicName,
    required String locationName,
    required String imageUrl,
  }) {
    return Opacity(
      opacity: 0.9,
      child: Container(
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
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: CachedNetworkImage(
                          imageUrl: imageUrl,
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) => const Icon(Icons.location_city, size: 24),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          clinicName,
                          style: AppTextStyles.bodyLg.copyWith(
                            color: AppColors.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        Text(
                          locationName,
                          style: AppTextStyles.bodySm.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                  decoration: BoxDecoration(
                    color: AppColors.tertiaryFixed,
                    borderRadius: BorderRadius.circular(999.0),
                  ),
                  child: Text(
                    'PENDING',
                    style: TextStyle(
                      color: AppColors.onTertiaryFixedVariant,
                      fontWeight: FontWeight.bold,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16.0),

            // Loading/Fetching bar
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                children: [
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Text(
                      'Fetching regional market benchmark data...',
                      style: AppTextStyles.bodySm.copyWith(
                        fontStyle: FontStyle.italic,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16.0),

            // Disabled action button
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tertiaryContainer,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: Text(
                    'Awaiting Data',
                    style: AppTextStyles.labelCaps.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.onTertiaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminNavTab({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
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
