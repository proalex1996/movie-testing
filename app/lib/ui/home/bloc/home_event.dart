import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../app.dart';

part 'home_event.freezed.dart';

abstract class HomeEvent extends BaseBlocEvent {
  const HomeEvent();
}

@freezed
class HomePageInitiated extends HomeEvent with _$HomePageInitiated {
  const factory HomePageInitiated() = _HomePageInitiated;
}

@freezed
class WatchListLoaded extends HomeEvent with _$WatchListLoaded {
  const factory WatchListLoaded() = _WatchListLoaded;
}

@freezed
class WatchListLoadMoreRequested extends HomeEvent
    with _$WatchListLoadMoreRequested {
  const factory WatchListLoadMoreRequested() = _WatchListLoadMoreRequested;
}

@freezed
class RelatedListLoaded extends HomeEvent with _$RelatedListLoaded {
  const factory RelatedListLoaded() = _RelatedListLoaded;
}

@freezed
class RelatedListLoadMoreRequested extends HomeEvent
    with _$RelatedListLoadMoreRequested {
  const factory RelatedListLoadMoreRequested() = _RelatedListLoadMoreRequested;
}

@freezed
class FavoriteListLoaded extends HomeEvent with _$FavoriteListLoaded {
  const factory FavoriteListLoaded() = _FavoriteListLoaded;
}

@freezed
class FavoriteListLoadMoreRequested extends HomeEvent
    with _$FavoriteListLoadMoreRequested {
  const factory FavoriteListLoadMoreRequested() =
      _FavoriteListLoadMoreRequested;
}
