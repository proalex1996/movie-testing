import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../../../../data.dart';

@Injectable()
class ApiWatchListDataMapper
    extends BaseDataMapper<ApiWatchListData, WatchList> {
  @override
  WatchList mapToEntity(ApiWatchListData? data) {
    return WatchList(
      adult: data?.adult ?? WatchList.defaultAdult,
      backdropPath: data?.backdropPath ?? WatchList.defaultBackdropPath,
      genreIds: data?.genreIds ?? WatchList.defaultGenreIds,
      id: data?.id ?? WatchList.defaultId,
      originalLanguage:
          data?.originalLanguage ?? WatchList.defaultOriginalLanguage,
      originalTitle: data?.originalTitle ?? WatchList.defaultOriginalTitle,
      overview: data?.overview ?? WatchList.defaultOverview,
      popularity: data?.popularity ?? WatchList.defaultPopularity,
      posterPath: data?.posterPath ?? WatchList.defaultPosterPath,
      releaseDate: data?.releaseDate ?? WatchList.defaultReleaseDate,
      title: data?.title ?? WatchList.defaultTitle,
      video: data?.video ?? WatchList.defaultVideo,
      voteAverage: data?.voteAverage ?? WatchList.defaultVoteAverage,
      voteCount: data?.voteCount ?? WatchList.defaultVoteCount,
    );
  }
}
