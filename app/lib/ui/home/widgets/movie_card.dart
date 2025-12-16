import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../app.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({
    required this.posterPath,
    required this.title,
    required this.onPressed,
    super.key,
  });

  final String posterPath;
  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              posterPath.isEmpty
                  ? const SizedBox.shrink()
                  : CachedNetworkImage(
                      imageUrl: 'https://image.tmdb.org/t/p/w500$posterPath'),
              Container(
                padding: EdgeInsets.all(Dimens.d8.responsive()),
                decoration: BoxDecoration(
                  color: AppColors.current.secondaryColor,
                  borderRadius: BorderRadius.circular(Dimens.d22.responsive()),
                ),
                child: Icon(
                  Icons.play_arrow,
                  color: AppColors.current.textPrimary,
                  size: Dimens.d20.responsive(),
                ),
              ),
            ],
          ),
          SizedBox(height: Dimens.d10.responsive()),
          SizedBox(
            width: Dimens.d162.responsive(),
            child: Text(
              title,
              style: AppTextStyles.heading4(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
