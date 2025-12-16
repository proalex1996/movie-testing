import 'package:domain/domain.dart';
import 'package:injectable/injectable.dart';

import '../../data.dart';

@LazySingleton(as: MovieRepository)
class WatchListRepositoryImpl implements MovieRepository {
  WatchListRepositoryImpl(
    this._appApiService,
    this._apiWatchListDataMapper,
    this._apiRelatedListDataMapper,
    this._apiFavoriteListDataMapper,
  );

  final AppApiService _appApiService;
  final ApiWatchListDataMapper _apiWatchListDataMapper;
  final ApiRelatedListDataMapper _apiRelatedListDataMapper;
  final ApiFavoriteListDataMapper _apiFavoriteListDataMapper;

  @override
  Future<List<WatchList>> getWatchList({
    required int page,
  }) async {
    final response = await _appApiService.getWatchList(page: page);

    return _apiWatchListDataMapper.mapToListEntity(response?.data);
  }

  @override
  Future<List<RelatedList>> getRelatedList({
    required int page,
  }) async {
    final response = await _appApiService.getRelatedList(page: page);

    return _apiRelatedListDataMapper.mapToListEntity(response?.data);
  }

  @override
  Future<List<FavoriteList>> getFavoriteList({
    required int page,
  }) async {
    final response = await _appApiService.getFavoriteList(page: page);

    return _apiFavoriteListDataMapper.mapToListEntity(response?.data);
  }
}
