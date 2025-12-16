import '../../domain.dart';

abstract class MovieRepository {
  Future<List<WatchList>> getWatchList({
    required int page,
  });

  Future<List<RelatedList>> getRelatedList({
    required int page,
  });

  Future<List<FavoriteList>> getFavoriteList({
    required int page,
  });
}
