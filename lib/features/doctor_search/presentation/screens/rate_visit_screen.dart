import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class RateVisitScreen extends StatefulWidget {
  final String name;
  final String imageUrl;

  const RateVisitScreen({
    super.key,
    required this.name,
    required this.imageUrl,
  });

  @override
  State<RateVisitScreen> createState() => _RateVisitScreenState();
}

class _RateVisitScreenState extends State<RateVisitScreen> {
  // Default values matching mockup design
  int _doctorRating = 4;
  int _priceRating = 3;
  int _communicationRating = 5;
  int _waitingRating = 4;

  final TextEditingController _feedbackController = TextEditingController();

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          color: AppColors.surface,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Back Arrow Button
                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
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
                  ),
                  // Centered Title
                  Text(
                    'Rate Your Visit',
                    style: AppTextStyles.headlineMd.copyWith(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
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
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // 1. Doctor Profile Section
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.surfaceVariant, width: 2.0),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha((0.05 * 255).round()),
                                  blurRadius: 10.0,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(48.0),
                              child: CachedNetworkImage(
                                imageUrl: widget.imageUrl,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                                errorWidget: (context, url, error) => const Icon(Icons.person, size: 48),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12.0), // stack-sm: 8px to stack-md: 16px
                          Text(
                            widget.name,
                            style: AppTextStyles.bodyLg.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32.0), // stack-lg: 32px

                    // 2. Rating Criteria Section (Card Container)
                    Container(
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
                          _buildRatingRow(
                            label: 'Doctor',
                            currentRating: _doctorRating,
                            onRatingChanged: (newRating) {
                              setState(() {
                                _doctorRating = newRating;
                              });
                            },
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Divider(color: AppColors.surfaceVariant, height: 1.0),
                          ),
                          _buildRatingRow(
                            label: 'Price Transparency',
                            currentRating: _priceRating,
                            onRatingChanged: (newRating) {
                              setState(() {
                                _priceRating = newRating;
                              });
                            },
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Divider(color: AppColors.surfaceVariant, height: 1.0),
                          ),
                          _buildRatingRow(
                            label: 'Communication',
                            currentRating: _communicationRating,
                            onRatingChanged: (newRating) {
                              setState(() {
                                _communicationRating = newRating;
                              });
                            },
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Divider(color: AppColors.surfaceVariant, height: 1.0),
                          ),
                          _buildRatingRow(
                            label: 'Waiting Time',
                            currentRating: _waitingRating,
                            onRatingChanged: (newRating) {
                              setState(() {
                                _waitingRating = newRating;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24.0),

                    // 3. Feedback Input Section
                    TextField(
                      controller: _feedbackController,
                      maxLines: 5,
                      style: AppTextStyles.bodyMd.copyWith(color: AppColors.onSurface),
                      decoration: InputDecoration(
                        hintText: 'Share more about your visit (optional)',
                        hintStyle: AppTextStyles.bodyMd.copyWith(color: AppColors.outline),
                        filled: true,
                        fillColor: AppColors.surfaceContainerLowest,
                        contentPadding: const EdgeInsets.all(16.0),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(color: AppColors.outlineVariant),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(color: AppColors.primaryContainer, width: 2.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                          borderSide: const BorderSide(color: AppColors.outlineVariant),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 4. Sticky Bottom Action Bar
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: AppColors.surfaceVariant),
                ),
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 56.0,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Thank you for rating ${widget.name}! Review submitted successfully.'),
                          backgroundColor: AppColors.primaryContainer,
                        ),
                      );
                      context.go('/home');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryContainer,
                      foregroundColor: AppColors.onPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28.0), // rounded-full
                      ),
                      elevation: 4.0,
                    ),
                    child: Text(
                      'Submit Review',
                      style: AppTextStyles.headlineMd.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingRow({
    required String label,
    required int currentRating,
    required ValueChanged<int> onRatingChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.bodyMd.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ),
        Row(
          children: List.generate(5, (index) {
            final starIndex = index + 1;
            final isFilled = starIndex <= currentRating;

            return GestureDetector(
              onTap: () => onRatingChanged(starIndex),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                child: Icon(
                  Icons.star,
                  size: 28,
                  color: isFilled ? const Color(0xFFF59E0B) : AppColors.outlineVariant,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
