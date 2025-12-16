import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_list.freezed.dart';
  
@freezed
class FavoriteList with _$FavoriteList {
    const factory FavoriteList({
        @Default(FavoriteList.defaultAdult) bool adult,
@Default(FavoriteList.defaultBackdropPath) String backdropPath,
@Default(FavoriteList.defaultGenreIds) List<int> genreIds,
@Default(FavoriteList.defaultId) int id,
@Default(FavoriteList.defaultOriginalLanguage) String originalLanguage,
@Default(FavoriteList.defaultOriginalTitle) String originalTitle,
@Default(FavoriteList.defaultOverview) String overview,
@Default(FavoriteList.defaultPopularity) double popularity,
@Default(FavoriteList.defaultPosterPath) String posterPath,
@Default(FavoriteList.defaultReleaseDate) String releaseDate,
@Default(FavoriteList.defaultTitle) String title,
@Default(FavoriteList.defaultVideo) bool video,
@Default(FavoriteList.defaultVoteAverage) double voteAverage,
@Default(FavoriteList.defaultVoteCount) int voteCount,
    }) = _FavoriteList;
  
    static const defaultAdult = false;
static const defaultBackdropPath = '';
static const defaultGenreIds = <int>[];
static const defaultId = 0;
static const defaultOriginalLanguage = '';
static const defaultOriginalTitle = '';
static const defaultOverview = '';
static const defaultPopularity = 0.0;
static const defaultPosterPath = '';
static const defaultReleaseDate = '';
static const defaultTitle = '';
static const defaultVideo = false;
static const defaultVoteAverage = 0.0;
static const defaultVoteCount = 0;
}  
