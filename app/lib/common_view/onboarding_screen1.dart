import 'package:flutter/material.dart';

import '../app.dart';
import 'common_button.dart';
import 'page_indicator.dart';

class OnboardingScreen1 extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final int currentPage;

  const OnboardingScreen1({
    required this.onNext,
    required this.onSkip,
    required this.currentPage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.current.tertiaryColor,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Dimens.d26.responsive()),
          child: Column(
            children: [
              SizedBox(height: Dimens.d5.responsive()),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: onSkip,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.body(
                      color: const Color(0xFFD4D4D4),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildPoster(Assets.images.poster1),
                            SizedBox(width: Dimens.d10.responsive()),
                            _buildPoster(Assets.images.poster3),
                            SizedBox(width: Dimens.d10.responsive()),
                            _buildPoster(Assets.images.poster5),
                          ],
                        ),
                        SizedBox(height: Dimens.d11.responsive()),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildPoster(Assets.images.poster2),
                            SizedBox(width: Dimens.d10.responsive()),
                            _buildPoster(Assets.images.poster4),
                            SizedBox(width: Dimens.d10.responsive()),
                            _buildPoster(Assets.images.poster6),
                          ],
                        ),
                        SizedBox(height: Dimens.d40.responsive()),
                        Text(
                          'Tell us about your\nfavorite movie genres',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.heading3(
                            color: AppColors.current.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              PageIndicator(currentPage: currentPage),
              SizedBox(height: Dimens.d14.responsive()),
              CommonButton(
                text: 'Next',
                onPressed: onNext,
              ),
              SizedBox(height: context.safeAreaBottomPadding),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPoster(AssetGenImage asset) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
      child: asset.image(
        width: Dimens.d100.responsive(),
        height: Dimens.d140.responsive(),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: Dimens.d100.responsive(),
            height: Dimens.d140.responsive(),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(Dimens.d8.responsive()),
            ),
          );
        },
      ),
    );
  }
}
