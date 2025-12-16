import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_favorite_list_data.freezed.dart';
part 'api_favorite_list_data.g.dart';

@freezed
class ApiFavoriteListData with _$ApiFavoriteListData {

	const ApiFavoriteListData._();

	factory ApiFavoriteListData({
		@JsonKey(name: 'adult') bool? adult,
		@JsonKey(name: 'backdrop_path') String? backdropPath,
		@JsonKey(name: 'genre_ids') List<int>? genreIds,
		@JsonKey(name: 'id') int? id,
		@JsonKey(name: 'original_language') String? originalLanguage,
		@JsonKey(name: 'original_title') String? originalTitle,
		@JsonKey(name: 'overview') String? overview,
		@JsonKey(name: 'popularity') double? popularity,
		@JsonKey(name: 'poster_path') String? posterPath,
		@JsonKey(name: 'release_date') String? releaseDate,
		@JsonKey(name: 'title') String? title,
		@JsonKey(name: 'video') bool? video,
		@JsonKey(name: 'vote_average') double? voteAverage,
		@JsonKey(name: 'vote_count') int? voteCount,
	}) = _ApiFavoriteListData;

	factory ApiFavoriteListData.fromJson(Map<String, dynamic> json) => _$ApiFavoriteListDataFromJson(json);
}
