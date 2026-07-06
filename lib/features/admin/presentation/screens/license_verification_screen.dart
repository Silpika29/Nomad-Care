import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/admin_providers.dart';

class LicenseVerificationScreen extends ConsumerStatefulWidget {
  const LicenseVerificationScreen({super.key});

  @override
  ConsumerState<LicenseVerificationScreen> createState() => _LicenseVerificationScreenState();
}

class _LicenseVerificationScreenState extends ConsumerState<LicenseVerificationScreen> {
  String _selectedStatus = 'valid';

  @override
  Widget build(BuildContext context) {
    const String doctorId = '4'; // Dr. Wei Chen request ID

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
                        'Language Verification', // matches header in mockup image
                        style: AppTextStyles.headlineMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Filter list button
                  IconButton(
                    icon: const Icon(Icons.filter_list, color: AppColors.onSurfaceVariant),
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
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Priority Banner
                    Container(
                      color: AppColors.primaryContainer,
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'VERIFICATION QUEUE',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: AppColors.onPrimaryContainer.withAlpha(204),
                                  fontSize: 10,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              Text(
                                'Q-992-8810-BC',
                                style: AppTextStyles.headlineMd.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(8.0),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(51),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: const Icon(
                              Icons.verified_user,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Doctor Profile Summary
                          Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(12.0),
                              border: Border.all(color: AppColors.outlineVariant.withAlpha(77)),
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
                                Container(
                                  width: 64,
                                  height: 64,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.primaryFixed, width: 2.0),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(32.0),
                                    child: CachedNetworkImage(
                                      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuD5I9vPIFJk5Cxkli_HhjD6YPxbYt0e9x5RoF-HWWIjshHe6H8mzlvxtwYe5aUAwWA-tDcXofJlFLy9mXiuYYyR7LTKgri5aNmNQWqJL8r89FXQNXbzGisOxJKHX2wSyZwAsH_lrwiiaIRsgoZcw7k28_S35whwF_HywP7O1qMw7zmoVNdMX0Ka_D9OPJoQ3U5gjl03DRx90PyW-88QoUiIHdOgpcRCLoM53kM8Dz909DcnJyRxfA5aqToP22A6vuSvFBNtPSqZ1-tR',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16.0),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Dr. Wei Chen',
                                        style: AppTextStyles.headlineMd.copyWith(
                                          color: AppColors.onSurface,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 2.0),
                                      Text(
                                        'ID: NC-8829-WC • City Health Clinic',
                                        style: AppTextStyles.bodySm.copyWith(
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                      const SizedBox(height: 6.0),
                                      Row(
                                        children: [
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              color: AppColors.secondary,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 6.0),
                                          Text(
                                            'INTERNAL MEDICINE',
                                            style: AppTextStyles.labelCaps.copyWith(
                                              color: AppColors.secondary,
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
                          const SizedBox(height: 24.0),

                          // 2. Document Viewer
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'PRIMARY CREDENTIAL',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Opening full screen document viewer...')),
                                  );
                                },
                                child: Row(
                                  children: [
                                    const Icon(Icons.fullscreen, color: AppColors.primary, size: 16),
                                    const SizedBox(width: 4.0),
                                    Text(
                                      'VIEW FULL',
                                      style: AppTextStyles.labelCaps.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8.0),
                          Container(
                            height: 380,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.inverseSurface,
                              borderRadius: BorderRadius.circular(12.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha((0.15 * 255).round()),
                                  blurRadius: 10.0,
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: CachedNetworkImage(
                                      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBLfHkJ-q86rCgBfgw6xZTaccu1ny_r3eFUX-O5kZd-2YfDOjgWLY2c9yixJgRldeSAHGBPILJvomlKkbUJWUxWY7BUCxvKP773gye5ImnHCCR4acY-3qL2Q2oEsawEdgd7NKOQraGkdBWzYvkuBXvYM1OjtitSi7-0ANCHYHJnmStgeoQvzCYf-TXv7ytgChc-Vytdapt5Y3N0X7M0KzX07mZjgUMAiEBtLOt6k8ltfynLzbrNIOfcoXcRo8wC2S2QBzEi62CU6Z4f',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                // Zoom / Download Overlay Actions
                                Positioned(
                                  bottom: 16,
                                  right: 16,
                                  child: Column(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Zooming in certificate document...')),
                                          );
                                        },
                                        child: Container(
                                          width: 40,
                                          height: 40,
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(Icons.zoom_in, color: AppColors.onSurface),
                                        ),
                                      ),
                                      const SizedBox(height: 8.0),
                                      GestureDetector(
                                        onTap: () {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Downloading document source...')),
                                          );
                                        },
                                        child: Container(
                                          width: 40,
                                          height: 40,
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(Icons.download, color: AppColors.onSurface),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24.0),

                          // 3. Extracted Data Section
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'EXTRACTED DATA',
                                style: AppTextStyles.labelCaps.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8F5E9),
                                  borderRadius: BorderRadius.circular(999.0),
                                  border: Border.all(color: const Color(0xFFC8E6C9)),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.auto_awesome, color: Color(0xFF2E7D32), size: 12),
                                    const SizedBox(width: 4.0),
                                    Text(
                                      '98.4% OCR Confidence',
                                      style: AppTextStyles.labelCaps.copyWith(
                                        fontSize: 9,
                                        color: const Color(0xFF2E7D32),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8.0),
                          Column(
                            children: [
                              // License Number
                              Container(
                                padding: const EdgeInsets.all(12.0),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceContainer,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'License Number',
                                      style: AppTextStyles.labelCaps.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                        fontSize: 10,
                                      ),
                                    ),
                                    const SizedBox(height: 4.0),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'C 55291',
                                          style: AppTextStyles.bodyMd.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.onSurface,
                                          ),
                                        ),
                                        const Icon(Icons.check_circle, color: AppColors.secondary, size: 18),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8.0),

                              // Issuing Authority
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12.0),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceContainer,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Issuing Authority',
                                      style: AppTextStyles.labelCaps.copyWith(
                                        color: AppColors.onSurfaceVariant,
                                        fontSize: 10,
                                      ),
                                    ),
                                    const SizedBox(height: 4.0),
                                    Text(
                                      'Medical Board of California',
                                      style: AppTextStyles.bodyMd.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.onSurface,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8.0),

                              // Dates Grid Row
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(12.0),
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceContainer,
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Issue Date',
                                            style: AppTextStyles.labelCaps.copyWith(
                                              color: AppColors.onSurfaceVariant,
                                              fontSize: 10,
                                            ),
                                          ),
                                          const SizedBox(height: 4.0),
                                          Text(
                                            'Jan 12, 2018',
                                            style: AppTextStyles.bodyMd.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.onSurface,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8.0),
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(12.0),
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceContainer,
                                        borderRadius: BorderRadius.circular(8.0),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Expiry Date',
                                            style: AppTextStyles.labelCaps.copyWith(
                                              color: AppColors.onSurfaceVariant,
                                              fontSize: 10,
                                            ),
                                          ),
                                          const SizedBox(height: 4.0),
                                          Text(
                                            'Jan 31, 2026',
                                            style: AppTextStyles.bodyMd.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.onSurface,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 24.0),

                          // 4. Verification Status Decision
                          Text(
                            'VERIFICATION STATUS DECISION',
                            style: AppTextStyles.labelCaps.copyWith(
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(color: AppColors.outlineVariant),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _selectedStatus,
                                isExpanded: true,
                                icon: const Icon(Icons.expand_more, color: AppColors.onSurfaceVariant),
                                style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurface),
                                dropdownColor: Colors.white,
                                items: const [
                                  DropdownMenuItem(value: 'pending', child: Text('Pending Review')),
                                  DropdownMenuItem(value: 'valid', child: Text('Valid (Verified)')),
                                  DropdownMenuItem(value: 'expired', child: Text('Expired')),
                                  DropdownMenuItem(value: 'fraudulent', child: Text('Flag as Fraudulent')),
                                  DropdownMenuItem(value: 'incomplete', child: Text('Incomplete Documentation')),
                                ],
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() {
                                      _selectedStatus = value;
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 4.0),
                          Text(
                            'Status change will be logged for Audit ID: 442-A',
                            style: AppTextStyles.bodySm.copyWith(
                              fontStyle: FontStyle.italic,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 32.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Sticky Bottom Actions
            Container(
              padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0, bottom: 32.0),
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                border: Border(
                  top: BorderSide(color: AppColors.outlineVariant),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        ref.read(adminRequestsProvider.notifier).rejectRequest(doctorId);
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Dr. Wei Chen\'s license request rejected.'),
                            backgroundColor: AppColors.error,
                          ),
                        );
                      },
                      icon: const Icon(Icons.close, color: AppColors.error),
                      label: Text(
                        'Reject',
                        style: AppTextStyles.bodyLg.copyWith(
                          color: AppColors.error,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.error, width: 2.0),
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16.0),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ref.read(adminRequestsProvider.notifier).approveRequest(doctorId);
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Dr. Wei Chen\'s license approved successfully!'),
                            backgroundColor: AppColors.primaryContainer,
                          ),
                        );
                      },
                      icon: const Icon(Icons.check, color: Colors.white),
                      label: Text(
                        'Approve License',
                        style: AppTextStyles.bodyLg.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryContainer,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        elevation: 4.0,
                      ),
                    ),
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
