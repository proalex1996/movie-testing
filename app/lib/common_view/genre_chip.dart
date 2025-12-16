import 'package:flutter/material.dart';

import '../app.dart';

class GenreChip extends StatelessWidget {
  final String genre;
  final bool isSelected;
  final VoidCallback onTap;

  const GenreChip({
    super.key,
    required this.genre,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Dimens.d14.responsive(),
          vertical: Dimens.d7.responsive(),
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.current.primaryColor
              : const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(Dimens.d4.responsive()),
        ),
        child: Text(
          genre,
          style: AppTextStyles.subtextSm(
            color: AppColors.current.textPrimary,
          ),
        ),
      ),
    );
  }
}
