import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';

@Injectable()
class ApiRelatedListDataMapper
    extends BaseDataMapper<ApiRelatedListData, RelatedList> {
  @override
  RelatedList mapToEntity(ApiRelatedListData? data) {
    return RelatedList(
      adult: data?.adult ?? RelatedList.defaultAdult,
      backdropPath: data?.backdropPath ?? RelatedList.defaultBackdropPath,
      genreIds: data?.genreIds ?? RelatedList.defaultGenreIds,
      id: data?.id ?? RelatedList.defaultId,
      originalLanguage:
          data?.originalLanguage ?? RelatedList.defaultOriginalLanguage,
      originalTitle: data?.originalTitle ?? RelatedList.defaultOriginalTitle,
      overview: data?.overview ?? RelatedList.defaultOverview,
      popularity: data?.popularity ?? RelatedList.defaultPopularity,
      posterPath: data?.posterPath ?? RelatedList.defaultPosterPath,
      releaseDate: data?.releaseDate ?? RelatedList.defaultReleaseDate,
      title: data?.title ?? RelatedList.defaultTitle,
      video: data?.video ?? RelatedList.defaultVideo,
      voteAverage: data?.voteAverage ?? RelatedList.defaultVoteAverage,
      voteCount: data?.voteCount ?? RelatedList.defaultVoteCount,
      rating: data?.rating ?? RelatedList.defaultRating,
    );
  }
}
