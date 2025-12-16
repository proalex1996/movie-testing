import 'package:freezed_annotation/freezed_annotation.dart';

part 'watch_list.freezed.dart';

@freezed
class WatchList with _$WatchList {
  const factory WatchList({
    @Default(WatchList.defaultAdult) bool adult,
    @Default(WatchList.defaultBackdropPath) String backdropPath,
    @Default(WatchList.defaultGenreIds) List<int> genreIds,
    @Default(WatchList.defaultId) int id,
    @Default(WatchList.defaultOriginalLanguage) String originalLanguage,
    @Default(WatchList.defaultOriginalTitle) String originalTitle,
    @Default(WatchList.defaultOverview) String overview,
    @Default(WatchList.defaultPopularity) double popularity,
    @Default(WatchList.defaultPosterPath) String posterPath,
    @Default(WatchList.defaultReleaseDate) String releaseDate,
    @Default(WatchList.defaultTitle) String title,
    @Default(WatchList.defaultVideo) bool video,
    @Default(WatchList.defaultVoteAverage) double voteAverage,
    @Default(WatchList.defaultVoteCount) int voteCount,
  }) = _WatchList;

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
