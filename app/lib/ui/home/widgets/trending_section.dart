import 'package:carousel_slider/carousel_slider.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

class TrendingSection extends StatelessWidget {
  const TrendingSection({
    required this.onBookPressed,
    required this.relatedList,
    super.key,
  });

  final VoidCallback onBookPressed;
  final List<RelatedList> relatedList;

  @override
  Widget build(BuildContext context) {
    if (relatedList.isEmpty) {
      return const SizedBox.shrink();
    }

    return CarouselSlider.builder(
      options: CarouselOptions(
        height: Dimens.d200.responsive(),
        viewportFraction: 0.9,
        initialPage: 0,
        enableInfiniteScroll: true,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        scrollDirection: Axis.horizontal,
      ),
      itemCount: relatedList.length,
      itemBuilder: (context, index, realIndex) {
        return _TrendingCard(
          movie: relatedList[index],
          onBookPressed: onBookPressed,
        );
      },
    );
  }
}

class _TrendingCard extends StatelessWidget {
  const _TrendingCard({
    required this.movie,
    required this.onBookPressed,
  });

  final RelatedList movie;
  final VoidCallback onBookPressed;

  @override
  Widget build(BuildContext context) {
    final imageUrl = movie.backdropPath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${movie.backdropPath}'
        : null;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              )
            : null,
        color: imageUrl == null ? AppColors.current.secondaryColor : null,
      ),
      child: Container(
        padding: EdgeInsets.all(Dimens.d16.responsive()),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimens.d16.responsive()),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withOpacity(0.7),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'TRENDING',
              style: AppTextStyles.subtextSm(),
            ),
            SizedBox(height: Dimens.d5.responsive()),
            Text(
              movie.title.toUpperCase(),
              style: AppTextStyles.heading4(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: Dimens.d5.responsive()),
            Text(
              'A . ${movie.originalLanguage.toUpperCase()}',
              style: AppTextStyles.body(),
            ),
            SizedBox(height: Dimens.d5.responsive()),
            Text(
              movie.genreIds.isNotEmpty
                  ? 'GENRE ${movie.genreIds.first}'
                  : 'GENRE',
              style: AppTextStyles.body(),
            ),
            SizedBox(height: Dimens.d10.responsive()),
            Flexible(
              child: Row(
                children: [
                  GestureDetector(
                    onTap: onBookPressed,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: Dimens.d17.responsive(),
                        vertical: Dimens.d10.responsive(),
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF323232),
                            Color(0xFF767676),
                            Color(0xFF363535),
                          ],
                        ),
                        borderRadius:
                            BorderRadius.circular(Dimens.d30.responsive()),
                      ),
                      child: Text(
                        'Book',
                        style: AppTextStyles.heading4(),
                      ),
                    ),
                  ),
                  SizedBox(width: Dimens.d10.responsive()),
                  Text(
                    '2D.3D.4DX',
                    style: AppTextStyles.subtextSm(),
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
