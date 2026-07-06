import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _onboardingPages = [
    OnboardingData(
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuARGRF7-61jE-dNnCwpt_zyLVrwoajctVN76VTI6sdR3WIMJBQUAQ9jtQNjTv4l9vKpfGkDWGG5PcF43-5WZw9Kjc94mRs7FntyO1xXG9rbnsvCZQGEy3DaYa8SWphBK-IYHqmL9BQCSE-ruQTg7GinPRLCQjhORI0R7Q2YnDj5el_jFxAR5QqCVGgMCPVYr6gKtcn8L7NcX_JuOLzUR-tSnrcEzEmfCmhRR7KFkzE1VBjT-feiwaLGSXdWsoa-bMWxvWBDzHtKeSa_',
      title: 'Find verified doctors nearby',
      description: 'Quickly locate trusted, English-speaking healthcare professionals wherever your travels take you.',
    ),
    OnboardingData(
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA1Br8KE-bDwiAuvLOdpiYhJyWSGmnsSkCxo-B7QFnMfmj7ekReAGNecMoeViBkG_OPhcU97LJ5jU1ibHDaOfEuRR6OXEHudR2PTtKguenDAIAxTjrsIqvAZN-TvwxH9DFVTZS21_yfqSUC-M3XUkmo62XSRIAS3YR-i--wkXaZ3O2XaBcpruOnlIB_DWw6HIu0kgYZcxW4vIKGaBdTpTkLAuNEcp2cWCc2f87Xf0DrmLRAsNlczcsbxi0rdoxu5LB6gu6vYzRqRbxp',
      title: 'See transparent consultation fees',
      description: 'No surprises. View upfront costs for clinics and telehealth before you book your appointment abroad.',
    ),
    OnboardingData(
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuATSm3biFHHnCofTAv5MjSxavREJvNTLceXgSgC4HEgB1WYOVCJr87vzbkiYVdrfjz4yMTOsAA5QnQgT0aP-el1bntma-P1ANMTYr159Q-9cK_SR7b3ag8p02GyicopjOLJhTHshH5RILOpexi2mIFFvb_UeCZY5BeMH5GiL4aR7zM6R2XfWIupWVZRHnyIUqSJQoYGhiYqpD4XnuzTgv_IOOGyeE8rKVhgu1H2i8a8tgqmT0zcViuaJEZHX9vckSpE6D6rZ1zC7hrL',
      title: 'Get care in your preferred language',
      description: 'Connect with healthcare professionals who speak your language, ensuring clear communication anywhere in the world.',
    ),
    OnboardingData(
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuB6TvM37bhO3wI3LqHgpvBBfG0H5Ir_KpSd85HkWqhifOd4fnGj0m7vzuP6y6XdPqEOjYnqQTfVE6_y6WkuBHN1PSKwhcjzxC935aer--KALKdsPpHP20J3HLKEdDAZv4EcQck3BV7cE9cMl2-vdlQxPCtN8w1zLKb0gqk7XlPaJmrdGHv5yd4dOawTO0lvIZjjOfP8gJ2JsIMI7pvjpxuPX9oBokm0XpLUF0-DcKcly0DDHogSVUWbMiRzjeLrqVtli1359y3fBFeG',
      title: 'Emergency assistance anytime',
      description: 'Get immediate help from local medical professionals and our 24/7 support team, wherever you are.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      context.go('/login');
    }
  }

  void _onSkip() {
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = _currentPage == _onboardingPages.length - 1;
    final String actionButtonText = isLastPage ? 'Get Started' : 'Continue';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Header: Top Navigation
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'NomadCare',
                      style: AppTextStyles.headlineMd.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: _onSkip,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Skip',
                        style: AppTextStyles.bodyMd.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Main Content Area
            Padding(
              padding: const EdgeInsets.only(top: 70.0, bottom: 130.0),
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _onboardingPages.length,
                itemBuilder: (context, index) {
                  final data = _onboardingPages[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration Area
                        Container(
                          constraints: const BoxConstraints(
                            maxWidth: 300,
                            maxHeight: 300,
                          ),
                          child: AspectRatio(
                            aspectRatio: 1.0,
                            child: CachedNetworkImage(
                              imageUrl: data.imageUrl,
                              fit: BoxFit.contain,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                                ),
                              ),
                              errorWidget: (context, url, error) => const Icon(
                                Icons.error_outline,
                                size: 48,
                                color: AppColors.error,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32.0), // stack-lg: 32px

                        // Typography: Title and Description
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Column(
                            children: [
                              Text(
                                data.title,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.headlineLgMobile.copyWith(
                                  color: AppColors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 8.0), // stack-sm: 8px
                              Text(
                                data.description,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.bodyMd.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Actions: Pagination and Action Button
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Pagination dots centered above the CTA button
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: _onboardingPages.length,
                    effect: const ExpandingDotsEffect(
                      dotWidth: 8,
                      dotHeight: 8,
                      activeDotColor: AppColors.primary,
                      dotColor: AppColors.surfaceVariant,
                      expansionFactor: 4, // 8 * 4 = 32px active width
                      spacing: 8.0, // gap-2
                    ),
                  ),
                  const SizedBox(height: 16.0), // gap-stack-md: 16px
                  
                  // Action Button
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
                        onPressed: _onNext,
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
                          actionButtonText,
                          style: AppTextStyles.headlineMd.copyWith(
                            color: AppColors.onPrimary,
                            fontWeight: FontWeight.bold,
                      ),
                    ),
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

class OnboardingData {
  final String imageUrl;
  final String title;
  final String description;

  OnboardingData({
    required this.imageUrl,
    required this.title,
    required this.description,
  });
}
