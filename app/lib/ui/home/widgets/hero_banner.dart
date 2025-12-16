import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({
    required this.onWatchTrailerPressed,
    required this.favoriteList,
    super.key,
  });

  final VoidCallback onWatchTrailerPressed;
  final List<FavoriteList> favoriteList;

  @override
  Widget build(BuildContext context) {
    final movie = favoriteList.isNotEmpty ? favoriteList.first : null;

    return Container(
      width: double.infinity,
      height: Dimens.d279.responsive(),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimens.d48.responsive()),
        image: (movie?.backdropPath ?? '').isEmpty
            ? null
            : DecorationImage(
                image: NetworkImage(
                    'https://image.tmdb.org/t/p/w500${movie?.backdropPath}'),
                fit: BoxFit.cover,
              ),
      ),
      child: Stack(
        children: [
          if (movie != null) ...[
            Positioned(
              left: Dimens.d20.responsive(),
              bottom: Dimens.d60.responsive(),
              right: Dimens.d20.responsive(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title.toUpperCase(),
                    style: AppTextStyles.heading3(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: Dimens.d8.responsive()),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: Dimens.d16.responsive(),
                      ),
                      SizedBox(width: Dimens.d4.responsive()),
                      Text(
                        movie.voteAverage.toStringAsFixed(1),
                        style: AppTextStyles.body(),
                      ),
                      SizedBox(width: Dimens.d12.responsive()),
                      Text(
                        movie.originalLanguage.toUpperCase(),
                        style: AppTextStyles.body(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          Positioned(
            right: Dimens.d20.responsive(),
            bottom: Dimens.d20.responsive(),
            child: GestureDetector(
              onTap: onWatchTrailerPressed,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimens.d12.responsive(),
                  vertical: Dimens.d8.responsive(),
                ),
                decoration: BoxDecoration(
                  color: AppColors.current.secondaryColor,
                  borderRadius: BorderRadius.circular(Dimens.d22.responsive()),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Watch Trailer',
                      style: AppTextStyles.subtextSm(),
                    ),
                    SizedBox(width: Dimens.d8.responsive()),
                    Icon(
                      Icons.play_arrow,
                      color: AppColors.current.textPrimary,
                      size: Dimens.d20.responsive(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
