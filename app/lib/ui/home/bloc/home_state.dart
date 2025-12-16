import 'package:domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../app.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState extends BaseBlocState with _$HomeState {
  const HomeState._();

  const factory HomeState({
    @Default([]) List<WatchList> watchList,
    @Default(1) int watchListPage,
    @Default(false) bool watchListIsLastPage,
    @Default([]) List<RelatedList> relatedList,
    @Default(1) int relatedListPage,
    @Default(false) bool relatedListIsLastPage,
    @Default([]) List<FavoriteList> favoriteList,
    @Default(1) int favoriteListPage,
    @Default(false) bool favoriteListIsLastPage,
  }) = _HomeState;
}
