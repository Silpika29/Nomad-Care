import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class FraudDetectionScreen extends StatefulWidget {
  const FraudDetectionScreen({super.key});

  @override
  State<FraudDetectionScreen> createState() => _FraudDetectionScreenState();
}

class _FraudDetectionScreenState extends State<FraudDetectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _activities = [
    {
      'name': 'Dr. A. Sharma',
      'id': 'NC-88210-MD',
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAVlG1oW7u2RZ2ph2ogVtTX8ISYJP8PS4q54Yx99ZgDvY5IoxyNly-kHTtxlnKuPgRtIkNQI28ydQnfsNzdz5eWATis8Ip5Gc8EspPVNovUQuWEy2MEPeEbSNP6PNu3M5O52Au3yISaH0DHchWIbAdvA4zXM_jMWD9Zz96jWhM5M7EcuO41B4BJHSoWqzyFHj65e4S8ESVKbmGE5ZofOwsmffSTAtY0qzgFvrT9A_Erm-3qfAWMOtRinEaV82Dw8xLvn6G1Gef5sRGc',
      'risk': 'High Risk',
      'riskBgColor': AppColors.errorContainer,
      'riskTextColor': AppColors.onErrorContainer,
      'warningIcon': Icons.warning,
      'warningText': 'Mismatched ID Documents',
      'warningColor': AppColors.error,
      'date': 'Oct 24, 2023',
      'isInvestigate': true,
    },
    {
      'name': 'Maria Gonzales',
      'id': 'PT-4412-USR',
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDKd2KU8XBNNYUxJ_rHdqR03SCiRqoxq8HG3TQ_HpNlfD93jDjydvfYNj-IkOuyJToFbwFk0UZzQtQ1UwqhcGv2h97gq9Io21CuzsnJ-wQ1TVO5-TqReN5iZYrST5XYmep4icMd85HRv0HPeR_E8v0iL9w9J95lreZ-j8x4_C_gPKV6FK1DS10WAR9uXX3UvH6lxDp7WB6l6Zo3toS5uw0Ig817SHg0nxyXn9vbNX-Dx0sCssv-0CYP-5aW_-mWdQb1_u1dnKlSY-n_',
      'risk': 'Medium Risk',
      'riskBgColor': AppColors.secondaryContainer,
      'riskTextColor': AppColors.onSecondaryContainer,
      'warningIcon': Icons.device_hub,
      'warningText': 'Multiple IP Addresses',
      'warningColor': AppColors.secondary,
      'date': 'Oct 23, 2023',
      'isInvestigate': false,
    },
    {
      'name': 'Dr. Julian Vogel',
      'id': 'NC-11029-MD',
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAB2xDuwQM8CwXl4uIEsJLnBsk9gZT_Xxn7qc931AiZOlRqQLi5Fd5Lq0zyRr2ird7E3W8_hwxrj2gSL78bt0Ly5llA47AsiE4icL4yf7HQHjwX8KvrqkOnapbUSWGHNgpBTpk3_eRbrcDnvf7CM_-hHNAHQfaIjvs5wmI5Dd9mVKKQo71cXviR7YBsVsnR612W58vX_e_vkI0gZ-H3vpVGuvV2Hp-1txysAsqBSYuhjt6NFpZyv3WQxFlDRj--K0xZbDBZ7iulOvo7',
      'risk': 'Low Risk',
      'riskBgColor': AppColors.surfaceContainerHigh,
      'riskTextColor': AppColors.onSurfaceVariant,
      'warningIcon': Icons.history,
      'warningText': 'Late License Renewal',
      'warningColor': AppColors.onSurfaceVariant,
      'date': 'Oct 22, 2023',
      'isInvestigate': false,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredActivities = _activities.where((act) {
      final nameMatches = act['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      final idMatches = act['id'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      return nameMatches || idMatches;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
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
                            context.go('/admin-verification');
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
                        'Fraud Detection',
                        style: AppTextStyles.headlineMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Admin Profile Pic
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: CachedNetworkImage(
                        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBKo-aqHKIigMsgdjRoBRBWkcXPzpe3pxqTyLcLBaHqPrhAa3DqbPwSXuHi7MlGrE2ajGoMJ_n77vLQmlQzBdeUYfHmHe-dn_8ixX749mH7xk_xaeS4KSb0gIPklu1amYQwX04hcAKNcsGOI_0E4Npg35rKKfdu0q3G4XruEeD3XDpV7Zb0v0KjEjxknTWRKpAdf9powNGpKPIuVLNJTauvmd8teZQUMWpdN2ge7gaAQZBbxUDpGagYSmhuuIOu8EEh7VN0D0Cf8efV',
                        fit: BoxFit.cover,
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Stat Cards Grid
              Row(
                children: [
                  // Active Flags
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.outlineVariant.withAlpha(128)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Icon(Icons.flag, color: AppColors.error, size: 24),
                              Text(
                                'ACTIVE',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12.0),
                          Text(
                            '18',
                            style: AppTextStyles.headlineMd.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.onSurface,
                            ),
                          ),
                          Text(
                            'Total Flags',
                            style: AppTextStyles.bodySm.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12.0),

                  // Suspicious Bookings
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.outlineVariant.withAlpha(128)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Icon(Icons.event_busy, color: AppColors.secondary, size: 24),
                              Text(
                                'PENDING',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12.0),
                          Text(
                            '12',
                            style: AppTextStyles.headlineMd.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.onSurface,
                            ),
                          ),
                          Text(
                            'Bookings',
                            style: AppTextStyles.bodySm.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),

              // Duplicate License card spanning 100% width
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: AppColors.outlineVariant.withAlpha(128)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceContainerHigh,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.content_copy, color: AppColors.primary),
                    ),
                    const SizedBox(width: 16.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '04',
                          style: AppTextStyles.headlineMd.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.onSurface,
                          ),
                        ),
                        Text(
                          'Duplicate License Claims',
                          style: AppTextStyles.bodySm.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Duplicate Claims queue coming soon...')),
                        );
                      },
                      child: Text(
                        'View All',
                        style: AppTextStyles.labelCaps.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24.0),

              // 2. Search & Filter Row
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          _searchQuery = value;
                        });
                      },
                      style: AppTextStyles.bodySm.copyWith(color: AppColors.onSurface),
                      decoration: InputDecoration(
                        hintText: 'Search ID or Name...',
                        hintStyle: AppTextStyles.bodySm.copyWith(color: AppColors.outline),
                        prefixIcon: const Icon(Icons.search, color: AppColors.onSurfaceVariant),
                        filled: true,
                        fillColor: AppColors.surfaceContainerLowest,
                        contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(color: AppColors.outlineVariant),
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
                  ),
                  const SizedBox(width: 8.0),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Filter settings coming soon...')),
                      );
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: const Icon(Icons.tune, color: AppColors.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),

              // 3. Recent Activity Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Flagged Activity',
                    style: AppTextStyles.headlineMd.copyWith(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    'Sort by: Date',
                    style: AppTextStyles.labelCaps.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),

              // Activity Feed Cards list
              Column(
                children: filteredActivities.map((act) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.outlineVariant.withAlpha(128)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha((0.03 * 255).round()),
                            blurRadius: 10.0,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(24),
                                  child: CachedNetworkImage(
                                    imageUrl: act['imageUrl'],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      act['name'],
                                      style: AppTextStyles.headlineMd.copyWith(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'ID: ${act['id']}',
                                      style: AppTextStyles.bodySm.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                decoration: BoxDecoration(
                                  color: act['riskBgColor'],
                                  borderRadius: BorderRadius.circular(999.0),
                                ),
                                child: Text(
                                  act['risk'],
                                  style: AppTextStyles.labelCaps.copyWith(
                                    fontSize: 9,
                                    color: act['riskTextColor'],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12.0),
                          Row(
                            children: [
                              Icon(
                                act['warningIcon'],
                                color: act['warningColor'],
                                size: 16,
                              ),
                              const SizedBox(width: 6.0),
                              Text(
                                act['warningText'],
                                style: AppTextStyles.bodySm.copyWith(
                                  color: act['warningColor'],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Divider(color: Color(0x1A000000), height: 1.0),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Flagged: ${act['date']}',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                  fontSize: 10,
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Starting audit investigation for ${act['name']}...'),
                                      backgroundColor: AppColors.primary,
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: act['isInvestigate'] ? AppColors.primaryContainer : Colors.transparent,
                                  foregroundColor: act['isInvestigate'] ? Colors.white : AppColors.primary,
                                  elevation: act['isInvestigate'] ? 2.0 : 0.0,
                                  side: act['isInvestigate'] ? BorderSide.none : const BorderSide(color: AppColors.primary),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                                ),
                                child: Text(
                                  act['isInvestigate'] ? 'Investigate' : 'Review',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16.0),

              // 4. System Health Section
              Text(
                'System Health',
                style: AppTextStyles.headlineMd.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 12.0),
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8.0),
                            Text(
                              'Anomaly Engine Online',
                              style: AppTextStyles.bodyMd.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'Ver 4.2.0',
                          style: AppTextStyles.labelCaps.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20.0),

                    // Timeline Points
                    _buildTimelineRow(
                      icon: Icons.bolt,
                      iconBgColor: AppColors.primaryContainer,
                      title: 'New Pattern Detected',
                      description: 'Automated scripts detected attempting bulk booking from Region X.',
                      time: '12 Minutes Ago',
                      showLine: true,
                    ),
                    _buildTimelineRow(
                      icon: Icons.update,
                      iconBgColor: AppColors.surfaceContainerHigh,
                      iconColor: AppColors.onSurfaceVariant,
                      title: 'Blocklist Updated',
                      description: '42 malicious IP ranges added to regional firewall.',
                      time: '2 Hours Ago',
                      showLine: false,
                    ),
                  ],
                ),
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
              icon: Icons.pending_actions,
              label: 'Requests',
              isActive: false,
              onTap: () {
                context.go('/admin-verification');
              },
            ),
            _buildAdminNavTab(
              icon: Icons.medical_services,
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
              icon: Icons.security,
              label: 'Security',
              isActive: true,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineRow({
    required IconData icon,
    required Color iconBgColor,
    Color iconColor = Colors.white,
    required String title,
    required String description,
    required String time,
    required bool showLine,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 16),
              ),
              if (showLine)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.outlineVariant.withAlpha(128),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    description,
                    style: AppTextStyles.bodySm.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    time,
                    style: AppTextStyles.labelCaps.copyWith(
                      color: AppColors.outline,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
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
