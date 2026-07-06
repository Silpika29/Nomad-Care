import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 400),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(12.0),
                border: Border.all(color: AppColors.outlineVariant),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.08 * 255).round()),
                    blurRadius: 16.0,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo
                  Container(
                    width: 128,
                    height: 128,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: CachedNetworkImage(
                        imageUrl: 'https://lh3.googleusercontent.com/aida/AP1WRLvx9P3rJbYUseS7j84KWADz-6RYnyk1SI_9TZTOuxK5jZlQKak_b07kL0emgqfKBduytiSKPa4M-weAclxo8L1zjFbEX2PpOOGp2JvEoE3cbtmHct1Rto3o2Y9y1ePNK9bBMib6YFfF36AsSb3zQB6yxLmHZC-KTIhxzYGPbTvhRH9Kfwpc3ZNuDg_vGrwBq5ub65khYD702dxdLXAHAWG8JA_nmWwMA8NTxOc1QQWuEZlkNHP_Lle5hNsq',
                        fit: BoxFit.contain,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                          ),
                        ),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.healing_outlined,
                          size: 48,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32.0), // stack-lg: 32px

                  // Title
                  Text(
                    'Welcome to NomadCare',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headlineLg.copyWith(
                      color: AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 32.0), // stack-lg: 32px

                  // Action Buttons
                  Column(
                    children: [
                      // Continue with Email
                      SizedBox(
                        width: double.infinity,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryContainer.withAlpha((0.1 * 255).round()),
                                blurRadius: 20.0,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              context.go('/location-permission');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryContainer,
                              foregroundColor: AppColors.onPrimary,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.email_outlined,
                                  size: 20,
                                  color: AppColors.onPrimary,
                                ),
                                const SizedBox(width: 8.0),
                                Text(
                                  'Continue with Email',
                                  style: AppTextStyles.bodyMd.copyWith(
                                    color: AppColors.onPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16.0), // stack-md: 16px

                      // Continue with Google
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            context.go('/location-permission');
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.surfaceContainerLowest,
                            foregroundColor: AppColors.onSurface,
                            side: const BorderSide(color: AppColors.outlineVariant),
                            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CachedNetworkImage(
                                imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/36px-Google_%22G%22_logo.svg.png',
                                width: 20,
                                height: 20,
                                fit: BoxFit.contain,
                                errorWidget: (context, url, error) => const Icon(Icons.g_mobiledata),
                              ),
                              const SizedBox(width: 8.0),
                              Text(
                                'Continue with Google',
                                style: AppTextStyles.bodyMd.copyWith(
                                  color: AppColors.onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16.0), // stack-md: 16px

                      // Continue with Apple
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            context.go('/location-permission');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.inverseSurface,
                            foregroundColor: AppColors.inverseOnSurface,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CachedNetworkImage(
                                imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/f/fa/Apple_logo_black.svg/32px-Apple_logo_black.svg.png',
                                width: 20,
                                height: 20,
                                fit: BoxFit.contain,
                                color: Colors.white,
                                errorWidget: (context, url, error) => const Icon(Icons.apple),
                              ),
                              const SizedBox(width: 8.0),
                              Text(
                                'Continue with Apple',
                                style: AppTextStyles.bodyMd.copyWith(
                                  color: AppColors.inverseOnSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24.0), // stack-lg variant: 24px

                      // Continue as Guest Link
                      TextButton(
                        onPressed: () {
                          context.go('/location-permission');
                        },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Continue as Guest',
                          style: AppTextStyles.bodyMd.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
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
    );
  }
}
