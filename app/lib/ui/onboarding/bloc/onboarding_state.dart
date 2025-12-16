import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../app.dart';

part 'onboarding_state.freezed.dart';

@freezed
class OnboardingState extends BaseBlocState with _$OnboardingState {
  const OnboardingState._();

  const factory OnboardingState({
    @Default(0) int currentPage,
    @Default([]) List<String> selectedGenres,
    @Default(false) bool isCompleted,
  }) = _OnboardingState;
}
