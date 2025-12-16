import 'package:freezed_annotation/freezed_annotation.dart';

part 'related_list.freezed.dart';

@freezed
class RelatedList with _$RelatedList {
  const factory RelatedList({
    @Default(RelatedList.defaultAdult) bool adult,
    @Default(RelatedList.defaultBackdropPath) String backdropPath,
    @Default(RelatedList.defaultGenreIds) List<int> genreIds,
    @Default(RelatedList.defaultId) int id,
    @Default(RelatedList.defaultOriginalLanguage) String originalLanguage,
    @Default(RelatedList.defaultOriginalTitle) String originalTitle,
    @Default(RelatedList.defaultOverview) String overview,
    @Default(RelatedList.defaultPopularity) double popularity,
    @Default(RelatedList.defaultPosterPath) String posterPath,
    @Default(RelatedList.defaultReleaseDate) String releaseDate,
    @Default(RelatedList.defaultTitle) String title,
    @Default(RelatedList.defaultVideo) bool video,
    @Default(RelatedList.defaultVoteAverage) int voteAverage,
    @Default(RelatedList.defaultVoteCount) int voteCount,
    @Default(RelatedList.defaultRating) int rating,
  }) = _RelatedList;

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
  static const defaultVoteAverage = 0;
  static const defaultVoteCount = 0;
  static const defaultRating = 0;
}
