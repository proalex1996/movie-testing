import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

class RecommendedSection extends StatelessWidget {
  const RecommendedSection({
    required this.onSeeAllPressed,
    required this.onMoviePressed,
    required this.watchList,
    super.key,
  });

  final VoidCallback onSeeAllPressed;
  final Function(int) onMoviePressed;
  final List<WatchList> watchList;

  @override
  Widget build(BuildContext context) {
    if (watchList.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recommended Movies',
              style: AppTextStyles.heading4(),
            ),
            GestureDetector(
              onTap: onSeeAllPressed,
              child: Row(
                children: [
                  Text(
                    'See All',
                    style: AppTextStyles.body(
                      color: AppColors.current.primaryColor,
                    ),
                  ),
                  SizedBox(width: Dimens.d4.responsive()),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.current.primaryColor,
                    size: Dimens.d12.responsive(),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: Dimens.d15.responsive()),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: Dimens.d16.responsive(),
            mainAxisSpacing: Dimens.d16.responsive(),
            childAspectRatio: 0.5,
          ),
          itemCount: watchList.length,
          itemBuilder: (context, index) {
            final movie = watchList[index];
            return MovieCard(
              posterPath: movie.posterPath,
              title: movie.title,
              onPressed: () => onMoviePressed(index),
            );
          },
        ),
      ],
    );
  }
}
