import 'package:flutter/material.dart';

import '../../../app.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.userName,
    required this.location,
    required this.onSearchPressed,
    required this.onProfilePressed,
    required this.onLocationPressed,
    super.key,
  });

  final String userName;
  final String location;
  final VoidCallback onSearchPressed;
  final VoidCallback onProfilePressed;
  final VoidCallback onLocationPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hey, $userName',
              style: AppTextStyles.heading4(),
            ),
            SizedBox(height: Dimens.d5.responsive()),
            GestureDetector(
              onTap: onLocationPressed,
              child: Row(
                children: [
                  Text(
                    location,
                    style: AppTextStyles.body(),
                  ),
                  SizedBox(width: Dimens.d4.responsive()),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.current.primaryColor,
                    size: Dimens.d16.responsive(),
                  ),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: [
            _buildCircleButton(
              onPressed: onSearchPressed,
              icon: Icons.search,
            ),
            SizedBox(width: Dimens.d13.responsive()),
            _buildCircleButton(
              onPressed: onProfilePressed,
              icon: Icons.person_outline,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCircleButton({
    required VoidCallback onPressed,
    required IconData icon,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: Dimens.d50.responsive(),
        height: Dimens.d50.responsive(),
        decoration: BoxDecoration(
          color: AppColors.current.secondaryColor,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: AppColors.current.textPrimary,
          size: Dimens.d24.responsive(),
        ),
      ),
    );
  }
}
