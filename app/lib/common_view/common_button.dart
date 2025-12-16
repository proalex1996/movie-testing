import 'package:flutter/material.dart';

import '../app.dart';

class CommonButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CommonButton({
    required this.text,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: Dimens.d10.responsive(),
          vertical: Dimens.d13.responsive(),
        ),
        decoration: BoxDecoration(
          color: AppColors.current.primaryColor,
          borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
        ),
        child: Center(
          child: Text(
            text,
            style: AppTextStyles.bodyIg(
              color: AppColors.current.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
