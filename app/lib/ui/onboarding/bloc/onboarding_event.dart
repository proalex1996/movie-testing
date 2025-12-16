import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../app.dart';

part 'onboarding_event.freezed.dart';

abstract class OnboardingEvent extends BaseBlocEvent {
  const OnboardingEvent();
}

@freezed
class OnboardingPageInitiated extends OnboardingEvent
    with _$OnboardingPageInitiated {
  const factory OnboardingPageInitiated() = _OnboardingPageInitiated;
}

@freezed
class OnboardingNextPressed extends OnboardingEvent
    with _$OnboardingNextPressed {
  const factory OnboardingNextPressed() = _OnboardingNextPressed;
}

@freezed
class OnboardingSkipPressed extends OnboardingEvent
    with _$OnboardingSkipPressed {
  const factory OnboardingSkipPressed() = _OnboardingSkipPressed;
}

@freezed
class OnboardingGenreToggled extends OnboardingEvent
    with _$OnboardingGenreToggled {
  const factory OnboardingGenreToggled({required String genre}) =
      _OnboardingGenreToggled;
}

@freezed
class OnboardingCompleted extends OnboardingEvent with _$OnboardingCompleted {
  const factory OnboardingCompleted() = _OnboardingCompleted;
}
