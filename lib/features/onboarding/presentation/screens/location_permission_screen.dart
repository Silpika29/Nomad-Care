import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class LocationPermissionScreen extends StatelessWidget {
  const LocationPermissionScreen({super.key});

  void _onAllowLocation(BuildContext context) {
    // Prompt OS location permission or simulate it, then go home
    context.go('/home');
  }

  void _onNotNow(BuildContext context) {
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Subtle decorative background blur blob in the top-right
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withAlpha(25),
                  shape: BoxShape.circle,
                ),
                child: const SizedBox.expand(),
              ),
            ),
            
            // Main Content Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  const Spacer(),

                  // Central Illustration & Pulse Rings
                  Center(
                    child: SizedBox(
                      width: 320,
                      height: 320,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Outer pulse ring 2
                          Container(
                            width: 320,
                            height: 320,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primaryContainer.withAlpha(25),
                                width: 1.0,
                              ),
                            ),
                          ),
                          // Outer pulse ring 1
                          Container(
                            width: 280,
                            height: 280,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primaryContainer.withAlpha(50),
                                width: 1.0,
                              ),
                            ),
                          ),
                          // Core inner circle background
                          Container(
                            width: 240,
                            height: 240,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.surfaceContainerLow,
                            ),
                            padding: const EdgeInsets.all(24.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(120.0),
                              child: CachedNetworkImage(
                                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA2YisCU9PXF9vneup9RCRohQP-kPv7fy9PqZALnesH0XQXmq4BROYu2H7OiQEFCwOGpfHeq3MMCASOfLwWVQpOp8JKEwNm8j8f4AOZejBVNVS069szIjcrfB_IjvCijSzWW9j4WdDsi-iIZGD8Y01l3yMPJG8folYbx-kMnVaaXl9aWYGN4aOf7nF2OJyyebGR1oEBq0PSBituXjbLUOrsrSCZjjuqh5GJLikSHttVhp_BuVjwQzT8IvkshIXP2vIUTMQoDvj9rn0Q',
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                                  ),
                                ),
                                errorWidget: (context, url, error) => const Icon(
                                  Icons.location_on_outlined,
                                  size: 48,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 32.0), // stack-lg: 32px

                  // Text Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        Text(
                          'Find care near you',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.headlineLgMobile.copyWith(
                            color: AppColors.onBackground,
                          ),
                        ),
                        const SizedBox(height: 8.0), // stack-sm: 8px
                        Text(
                          'Allow location to find trusted healthcare providers near you',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyMd.copyWith(
                            color: AppColors.onSurfaceVariant,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Bottom Action Buttons
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Allow Location Button (Standard primary button style)
                        SizedBox(
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.0),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primaryContainer.withAlpha((0.15 * 255).round()),
                                  blurRadius: 20.0,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () => _onAllowLocation(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryContainer,
                                foregroundColor: AppColors.onPrimary,
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(vertical: 16.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              child: Text(
                                'Allow Location',
                                style: AppTextStyles.headlineMd.copyWith(
                                  color: AppColors.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16.0), // stack-md: 16px

                        // Not Now Button (Standard flat link style)
                        TextButton(
                          onPressed: () => _onNotNow(context),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(double.infinity, 48),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Not Now',
                            style: AppTextStyles.bodyMd.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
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
    );
  }
}
