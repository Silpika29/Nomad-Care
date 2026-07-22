import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class UserReportsScreen extends StatefulWidget {
  const UserReportsScreen({super.key});

  @override
  State<UserReportsScreen> createState() => _UserReportsScreenState();
}

class _UserReportsScreenState extends State<UserReportsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _activeFilter = 'All';

  final List<Map<String, dynamic>> _reports = [
    {
      'name': 'Mark J. Thompson',
      'date': 'Oct 24, 2023',
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAjjLoaY7roY_FcNIcLYE6TzqaS--wTPGNdYXPV1aRcjGokec6501Ltdd8aoOBpzPWqFiW_6SHqIk01ymq-LDRFswyzw11D4JTmS_SctxXnSOxT1M49ETFdQdm31jrudVWk4zpYB_dx2L71RLaWM0FBryT8DXqini0JItq0cxXBniuSwmHdJ_AcHs9ZBiqCN4yiq_HvmPLgv3LH0po45F9r6BpL9tvlL8LpO1e9_nDq068U9bXpI4v79t9hlhqAf4b6lLeJZhPeIeQR',
      'status': 'OPEN',
      'statusBg': AppColors.errorContainer,
      'statusText': AppColors.onErrorContainer,
      'target': 'Lisboa Skin Center',
      'targetIcon': Icons.local_hospital,
      'category': 'Pricing',
      'description': 'The clinic charged me double the advertised rate for a routine consultation without prior notice...',
      'isItalic': true,
      'isOpen': true,
      'secondaryIcon': Icons.more_horiz,
    },
    {
      'name': 'Elena Rossi',
      'date': 'Oct 23, 2023',
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDFtJOVGfsDd4jhoGQLxoK65Mh0SqqVh6gz5ROWX5dEFd5tas0qV65cO5uDSBSC-nM0OaarbvRUxWsl2BAsOFiMurehcMMQfXG6ZblzgZmK7fx3e9MMdnv-5Sh7mV77MAvGKdy2wNq8ZJgPURD__4EQdyTQ6IAfZnC3UcBkEv1XwuranmQ7PctNtzzxeWliJQd5i1bHEX86oV7SJJyOFgF8YXXmvVNW6nc_8GcczCHAeKlXXVOpX6UzJcjm6ogn0OxMCzKGcpw51reZ',
      'status': 'RESOLVED',
      'statusBg': AppColors.surfaceContainer,
      'statusText': AppColors.primary,
      'target': 'Dr. Sofia Mendes',
      'targetIcon': Icons.medical_services,
      'category': 'Behavior',
      'description': 'Wait times exceeded 3 hours and the staff was unresponsive to inquiries about the delay.',
      'isItalic': false,
      'isOpen': false,
      'secondaryIcon': null,
    },
    {
      'name': 'Anon. Reporter',
      'date': 'Oct 22, 2023',
      'imageUrl': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAIMIpTTwYSXXPipzu2ESBVcB1GmDUoDQbJ16AZHZ8Uynxu2d6LV6LT8ZZuGDML3au15VW1d-1Jz7X6-MCzx5wJtAhQPrQKrQLbuxKXGUXjW1atyTZj-ahkSTXoDRC8-vA9m8kWw2pHjG16H9M-sKMhF7RGkRG3UkLfZQTunwPbyvDMrWXked0_LJ0MFiNXFDg4MFUpS1s1symSeRkP91SrvclvtYrYtb7I5QSA5L6ug4lKakLdbVR9P_GUmtL8XIuZOO6doLgapVCE',
      'status': 'OPEN',
      'statusBg': AppColors.errorContainer,
      'statusText': AppColors.onErrorContainer,
      'target': 'Berlin Urgent Care',
      'targetIcon': Icons.local_hospital,
      'category': 'Safety',
      'description': 'Sanitary protocols in the waiting area were not being followed according to standard regulations...',
      'isItalic': true,
      'isOpen': true,
      'secondaryIcon': Icons.flag,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredReports = _reports.where((rep) {
      final matchesSearch = rep['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
          rep['target'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
          rep['description'].toString().toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesFilter = _activeFilter == 'All' || rep['category'] == _activeFilter;
      return matchesSearch && matchesFilter;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // matches #F5F7FA body background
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
                        'User Reports',
                        style: AppTextStyles.headlineMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Admin Profile Pic with Green status dot
                  Stack(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.primaryFixed, width: 2.0),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: CachedNetworkImage(
                            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCf__p9DPeGMhGoged44HpKnaCeaGI7IPxu9Qei7gC8IUT_CwPz_A3s48dsuy5zV8k75GgWSzZB2LJ9Cz_LH8nSvlhTApKT2dSD2ocsj12-drkVRV_Kk8EmCNMMGNU3Kkx68jcPfBWrqUMsWqkkQ77OZOgjcdopbdZxZHKCKnzON7lmMCXf54CDS9Y5EkKMiGNWCEtvXol3FuvaOTAdugdmINMKe6DLK2Ox1ca9ona6SWWcbXs4OLxaL52t2x3zS1KZJDRY7qXckQ6L',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2.0),
                          ),
                        ),
                      ),
                    ],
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
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
                style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurface),
                decoration: InputDecoration(
                  hintText: 'Search reports...',
                  hintStyle: AppTextStyles.bodyMd.copyWith(color: AppColors.outline),
                  prefixIcon: const Icon(Icons.search, color: AppColors.outline),
                  filled: true,
                  fillColor: AppColors.surfaceContainerLowest,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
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
              const SizedBox(height: 12.0),

              // 2. Horizontal Filter chips
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildFilterChip('All'),
                    _buildFilterChip('Pricing'),
                    _buildFilterChip('Behavior'),
                    _buildFilterChip('Misinformation'),
                    _buildFilterChip('Safety'),
                  ],
                ),
              ),
              const SizedBox(height: 20.0),

              // 3. Reports counter header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '24 PENDING REPORTS',
                    style: AppTextStyles.labelCaps.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Sorting list feed by date...')),
                      );
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.sort, color: AppColors.primary, size: 18),
                        const SizedBox(width: 4.0),
                        Text(
                          'Sort',
                          style: AppTextStyles.bodySm.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),

              // 4. Reports cards list
              Column(
                children: filteredReports.map((rep) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: AppColors.outlineVariant),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha((0.05 * 255).round()),
                            blurRadius: 15.0,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top info: avatar, name, date, status tag
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: CachedNetworkImage(
                                        imageUrl: rep['imageUrl'],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12.0),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        rep['name'],
                                        style: AppTextStyles.bodyMd.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        rep['date'],
                                        style: AppTextStyles.bodySm.copyWith(
                                          color: AppColors.outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                                decoration: BoxDecoration(
                                  color: rep['statusBg'],
                                  borderRadius: BorderRadius.circular(999.0),
                                ),
                                child: Text(
                                  rep['status'],
                                  style: AppTextStyles.labelCaps.copyWith(
                                    fontSize: 9,
                                    color: rep['statusText'],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12.0),

                          // Target item + Category Pill
                          Row(
                            children: [
                              Icon(rep['targetIcon'], color: AppColors.primary, size: 20),
                              const SizedBox(width: 8.0),
                              Text(
                                rep['target'],
                                style: AppTextStyles.bodyMd.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6.0),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2.0),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(4.0),
                              border: Border.all(color: AppColors.outlineVariant),
                            ),
                            child: Text(
                              rep['category'],
                              style: AppTextStyles.labelCaps.copyWith(
                                fontSize: 10,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10.0),

                          // Text description
                          Text(
                            '"${rep['description']}"',
                            style: AppTextStyles.bodySm.copyWith(
                              color: AppColors.onSurfaceVariant,
                              fontStyle: rep['isItalic'] ? FontStyle.italic : FontStyle.normal,
                            ),
                          ),
                          const SizedBox(height: 16.0),

                          // Actions button row
                          if (rep['isOpen'])
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Opening case study for ${rep['name']}...'),
                                          backgroundColor: AppColors.primary,
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                    ),
                                    child: const Text(
                                      'View Case',
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12.0),
                                GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Opening options for ${rep['name']}...'),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8.0),
                                      border: Border.all(color: AppColors.outlineVariant),
                                    ),
                                    child: Icon(rep['secondaryIcon'], color: AppColors.onSurfaceVariant),
                                  ),
                                ),
                              ],
                            )
                          else
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Viewing resolved case history for ${rep['name']}...'),
                                    ),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.primary),
                                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                child: Text(
                                  'Review History',
                                  style: AppTextStyles.bodySm.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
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
              isActive: true,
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
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryContainer : Colors.white,
            borderRadius: BorderRadius.circular(999.0),
            border: Border.all(color: isActive ? Colors.transparent : AppColors.outlineVariant),
          ),
          child: Center(
            child: Text(
              label,
              style: AppTextStyles.bodySm.copyWith(
                color: isActive ? Colors.white : AppColors.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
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
