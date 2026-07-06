import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../home/presentation/providers/navigation_provider.dart';
import '../providers/symptom_search_providers.dart';

class SymptomSearchScreen extends ConsumerStatefulWidget {
  const SymptomSearchScreen({super.key});

  @override
  ConsumerState<SymptomSearchScreen> createState() => _SymptomSearchScreenState();
}

class _SymptomSearchScreenState extends ConsumerState<SymptomSearchScreen> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    // Initialize controller with current provider value
    final initialQuery = ref.read(symptomSearchProvider);
    _searchController = TextEditingController(text: initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Helper lists of specialist data for dynamic filtering demo
  final List<Map<String, dynamic>> _allSpecialists = [
    {
      'title': 'General Physician',
      'subtitle': 'Primary care & common illnesses',
      'icon': Icons.medical_services_outlined,
      'symptoms': ['Fever', 'Cough', 'Stomach Pain', 'Vomiting']
    },
    {
      'title': 'Gastroenterologist',
      'subtitle': 'Digestive system experts',
      'icon': Icons.layers_outlined, // represents stack/layers stomach icon
      'symptoms': ['Stomach Pain', 'Vomiting']
    },
    {
      'title': 'ENT Specialist',
      'subtitle': 'Ear, nose, and throat',
      'icon': Icons.hearing_outlined,
      'symptoms': ['Cough', 'Fever']
    },
  ];

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(symptomSearchProvider);

    // Keep controller in sync if provider updates from chip selection
    if (_searchController.text != query) {
      _searchController.text = query;
      _searchController.selection = TextSelection.fromPosition(
        TextPosition(offset: _searchController.text.length),
      );
    }

    // Filter specialists list based on the active query
    final filteredSpecialists = _allSpecialists.where((spec) {
      if (query.isEmpty) return true;
      final symptomsList = spec['symptoms'] as List<String>;
      return symptomsList.any(
        (symptom) => symptom.toLowerCase().contains(query.toLowerCase()),
      );
    }).toList();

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
                  // Back Button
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
                    'Search',
                    style: AppTextStyles.headlineMd.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Spacer to maintain centering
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
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Search Bar Input
                    Container(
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
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: AppColors.secondary),
                          const SizedBox(width: 8.0),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (val) {
                                ref.read(symptomSearchProvider.notifier).setQuery(val);
                              },
                              decoration: InputDecoration(
                                hintText: 'Search symptoms...',
                                hintStyle: AppTextStyles.bodyMd.copyWith(
                                  color: AppColors.onSurfaceVariant.withAlpha((0.7 * 255).round()),
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 14.0),
                              ),
                              style: AppTextStyles.bodyMd.copyWith(
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                          if (query.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                ref.read(symptomSearchProvider.notifier).setQuery('');
                              },
                              child: const Icon(Icons.close, color: AppColors.outline, size: 20),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16.0),

                    // Filter Chips horizontal scroll
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      child: Row(
                        children: ['Fever', 'Stomach Pain', 'Vomiting', 'Cough'].map((symptom) {
                          final isSelected = query.toLowerCase() == symptom.toLowerCase();
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: GestureDetector(
                              onTap: () {
                                ref.read(symptomSearchProvider.notifier).setQuery(
                                  isSelected ? '' : symptom,
                                );
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryContainer
                                      : AppColors.surfaceContainerLowest,
                                  borderRadius: BorderRadius.circular(999.0),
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
                                child: Text(
                                  symptom,
                                  style: AppTextStyles.labelCaps.copyWith(
                                    color: isSelected
                                        ? AppColors.onPrimary
                                        : AppColors.onSurfaceVariant,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 32.0),

                    // Recommended Specialists Header
                    Text(
                      'Recommended Specialists',
                      style: AppTextStyles.bodyLg.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16.0),

                    // Recommended Specialists List
                    if (filteredSpecialists.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 32.0),
                          child: Text(
                            'No specialists found for "$query"',
                            style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
                          ),
                        ),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: filteredSpecialists.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 12.0),
                        itemBuilder: (context, index) {
                          final spec = filteredSpecialists[index];
                          return Container(
                            padding: const EdgeInsets.all(16.0),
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
                            child: Row(
                              children: [
                                // Left Icon Box
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceContainer,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Icon(
                                    spec['icon'] as IconData,
                                    color: AppColors.primaryContainer,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 16.0),

                                // Title & Description
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        spec['title'] as String,
                                        style: AppTextStyles.bodyMd.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.onSurface,
                                        ),
                                      ),
                                      const SizedBox(height: 4.0),
                                      Text(
                                        spec['subtitle'] as String,
                                        style: AppTextStyles.bodySm.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8.0),

                                // View Doctors Button
                                OutlinedButton(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Showing doctors for ${spec['title']}...'),
                                        backgroundColor: AppColors.primaryContainer,
                                      ),
                                    );
                                    // Navigate to home and trigger filter if needed
                                    ref.read(homeTabProvider.notifier).setTab(HomeTab.home);
                                    context.go('/home');
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppColors.primaryContainer,
                                    side: const BorderSide(color: AppColors.primaryContainer),
                                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                  child: Text(
                                    'View Doctors',
                                    style: AppTextStyles.labelCaps.copyWith(
                                      color: AppColors.primaryContainer,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
            _buildNavTab(ref, context, HomeTab.home, Icons.home, 'Home', true),
            _buildNavTab(ref, context, HomeTab.clinics, Icons.medical_services, 'Clinics', false),
            _buildNavTab(ref, context, HomeTab.trips, Icons.flight_takeoff, 'Trips', false),
            _buildNavTab(ref, context, HomeTab.profile, Icons.person, 'Profile', false),
          ],
        ),
      ),
    );
  }

  Widget _buildNavTab(
    WidgetRef ref,
    BuildContext context,
    HomeTab tab,
    IconData icon,
    String label,
    bool isActive,
  ) {
    return GestureDetector(
      onTap: () {
        ref.read(homeTabProvider.notifier).setTab(tab);
        context.go('/home');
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
