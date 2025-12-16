import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'home.dart';

@Injectable()
class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  HomeBloc(
    this._getWatchListUseCase,
    this._getRelatedListUseCase,
    this._getFavoriteListUseCase,
  ) : super(const HomeState()) {
    on<HomePageInitiated>(
      _onHomePageInitiated,
      transformer: log(),
    );
    on<WatchListLoaded>(
      _onWatchListLoaded,
      transformer: log(),
    );
    on<WatchListLoadMoreRequested>(
      _onWatchListLoadMoreRequested,
      transformer: log(),
    );
    on<RelatedListLoaded>(
      _onRelatedListLoaded,
      transformer: log(),
    );
    on<RelatedListLoadMoreRequested>(
      _onRelatedListLoadMoreRequested,
      transformer: log(),
    );
    on<FavoriteListLoaded>(
      _onFavoriteListLoaded,
      transformer: log(),
    );
    on<FavoriteListLoadMoreRequested>(
      _onFavoriteListLoadMoreRequested,
      transformer: log(),
    );
  }

  final GetWatchListUseCase _getWatchListUseCase;
  final GetRelatedListUseCase _getRelatedListUseCase;
  final GetFavoriteListUseCase _getFavoriteListUseCase;

  FutureOr<void> _onHomePageInitiated(
    HomePageInitiated event,
    Emitter<HomeState> emit,
  ) async {
    add(const WatchListLoaded());
    add(const RelatedListLoaded());
    add(const FavoriteListLoaded());
  }

  FutureOr<void> _onWatchListLoaded(
    WatchListLoaded event,
    Emitter<HomeState> emit,
  ) async {
    await _getWatchList(
      emit: emit,
      isInitialLoad: true,
    );
  }

  FutureOr<void> _onWatchListLoadMoreRequested(
    WatchListLoadMoreRequested event,
    Emitter<HomeState> emit,
  ) async {
    await _getWatchList(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onRelatedListLoaded(
    RelatedListLoaded event,
    Emitter<HomeState> emit,
  ) async {
    await _getRelatedList(
      emit: emit,
      isInitialLoad: true,
    );
  }

  FutureOr<void> _onRelatedListLoadMoreRequested(
    RelatedListLoadMoreRequested event,
    Emitter<HomeState> emit,
  ) async {
    await _getRelatedList(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onFavoriteListLoaded(
    FavoriteListLoaded event,
    Emitter<HomeState> emit,
  ) async {
    await _getFavoriteList(
      emit: emit,
      isInitialLoad: true,
    );
  }

  FutureOr<void> _onFavoriteListLoadMoreRequested(
    FavoriteListLoadMoreRequested event,
    Emitter<HomeState> emit,
  ) async {
    await _getFavoriteList(
      emit: emit,
      isInitialLoad: false,
    );
  }

  Future<void> _getWatchList({
    required Emitter<HomeState> emit,
    required bool isInitialLoad,
  }) async {
    return runBlocCatching(
      action: () async {
        final page = isInitialLoad ? 1 : state.watchListPage;
        final watchListOutput = await _getWatchListUseCase.execute(
          GetWatchListInput(page: page),
        );

        final newList = isInitialLoad
            ? watchListOutput.watchList
            : [...state.watchList, ...watchListOutput.watchList];

        emit(
          state.copyWith(
            watchList: newList,
            watchListPage: page + 1,
            watchListIsLastPage: watchListOutput.watchList.isEmpty,
          ),
        );
      },
    );
  }

  Future<void> _getRelatedList({
    required Emitter<HomeState> emit,
    required bool isInitialLoad,
  }) async {
    return runBlocCatching(
      action: () async {
        final page = isInitialLoad ? 1 : state.relatedListPage;
        final relatedListOutput = await _getRelatedListUseCase.execute(
          GetRelatedListInput(page: page),
        );

        final newList = isInitialLoad
            ? relatedListOutput.relatedList
            : [...state.relatedList, ...relatedListOutput.relatedList];

        emit(
          state.copyWith(
            relatedList: newList,
            relatedListPage: page + 1,
            relatedListIsLastPage: relatedListOutput.relatedList.isEmpty,
          ),
        );
      },
    );
  }

  Future<void> _getFavoriteList({
    required Emitter<HomeState> emit,
    required bool isInitialLoad,
  }) async {
    return runBlocCatching(
      action: () async {
        final page = isInitialLoad ? 1 : state.favoriteListPage;
        final favoriteListOutput = await _getFavoriteListUseCase.execute(
          GetFavoriteListInput(page: page),
        );

        final newList = isInitialLoad
            ? favoriteListOutput.favoriteList
            : [...state.favoriteList, ...favoriteListOutput.favoriteList];

        emit(
          state.copyWith(
            favoriteList: newList,
            favoriteListPage: page + 1,
            favoriteListIsLastPage: favoriteListOutput.favoriteList.isEmpty,
          ),
        );
      },
    );
  }
}
