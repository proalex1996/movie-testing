import 'package:flutter/material.dart';

import '../app.dart';
import 'genre_chip.dart';
import 'common_button.dart';
import 'page_indicator.dart';

class OnboardingScreen2 extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onSkip;
  final int currentPage;
  final List<String> selectedGenres;
  final Function(String) onGenreToggle;

  const OnboardingScreen2({
    required this.onNext,
    required this.onSkip,
    required this.currentPage,
    required this.selectedGenres,
    required this.onGenreToggle,
    super.key,
  });

  static const List<String> genres = [
    'Action',
    'Adventure',
    'Drama',
    'Comedy',
    'Crime',
    'Documentary',
    'Sports',
    'Fantasy',
    'Horror',
    'Music',
    'Western',
    'Thriller',
    'Sci-fi',
  ];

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
              SizedBox(height: Dimens.d40.responsive()),
              Text(
                'Select thr genres you\nlike to watch',
                textAlign: TextAlign.center,
                style: AppTextStyles.heading3(
                  color: AppColors.current.textPrimary,
                ),
              ),
              SizedBox(height: Dimens.d40.responsive()),
              Expanded(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: Dimens.d6.responsive(),
                    runSpacing: Dimens.d6.responsive(),
                    alignment: WrapAlignment.center,
                    children: genres.map((genre) {
                      return GenreChip(
                        genre: genre,
                        isSelected: selectedGenres.contains(genre),
                        onTap: () => onGenreToggle(genre),
                      );
                    }).toList(),
                  ),
                ),
              ),
              SizedBox(height: Dimens.d20.responsive()),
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
}
