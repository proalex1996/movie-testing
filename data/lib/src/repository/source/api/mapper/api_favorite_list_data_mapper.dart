import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';

@Injectable()
class ApiFavoriteListDataMapper
    extends BaseDataMapper<ApiFavoriteListData, FavoriteList> {
  @override
  FavoriteList mapToEntity(ApiFavoriteListData? data) {
    return FavoriteList(
      adult: data?.adult ?? FavoriteList.defaultAdult,
      backdropPath: data?.backdropPath ?? FavoriteList.defaultBackdropPath,
      genreIds: data?.genreIds ?? FavoriteList.defaultGenreIds,
      id: data?.id ?? FavoriteList.defaultId,
      originalLanguage:
          data?.originalLanguage ?? FavoriteList.defaultOriginalLanguage,
      originalTitle: data?.originalTitle ?? FavoriteList.defaultOriginalTitle,
      overview: data?.overview ?? FavoriteList.defaultOverview,
      popularity: data?.popularity ?? FavoriteList.defaultPopularity,
      posterPath: data?.posterPath ?? FavoriteList.defaultPosterPath,
      releaseDate: data?.releaseDate ?? FavoriteList.defaultReleaseDate,
      title: data?.title ?? FavoriteList.defaultTitle,
      video: data?.video ?? FavoriteList.defaultVideo,
      voteAverage: data?.voteAverage ?? FavoriteList.defaultVoteAverage,
      voteCount: data?.voteCount ?? FavoriteList.defaultVoteCount,
    );
  }
}
