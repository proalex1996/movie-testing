import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'onboarding.dart';

@Injectable()
class OnboardingBloc extends BaseBloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc() : super(const OnboardingState()) {
    on<OnboardingPageInitiated>(
      _onOnboardingPageInitiated,
      transformer: log(),
    );
    on<OnboardingNextPressed>(
      _onOnboardingNextPressed,
      transformer: log(),
    );
    on<OnboardingSkipPressed>(
      _onOnboardingSkipPressed,
      transformer: log(),
    );
    on<OnboardingGenreToggled>(
      _onOnboardingGenreToggled,
      transformer: log(),
    );
    on<OnboardingCompleted>(
      _onOnboardingCompleted,
      transformer: log(),
    );
  }

  FutureOr<void> _onOnboardingPageInitiated(
    OnboardingPageInitiated event,
    Emitter<OnboardingState> emit,
  ) {}

  FutureOr<void> _onOnboardingNextPressed(
    OnboardingNextPressed event,
    Emitter<OnboardingState> emit,
  ) {
    final nextPage = state.currentPage + 1;
    if (nextPage < 2) {
      emit(state.copyWith(currentPage: nextPage));
    } else {
      add(const OnboardingCompleted());
    }
  }

  FutureOr<void> _onOnboardingSkipPressed(
    OnboardingSkipPressed event,
    Emitter<OnboardingState> emit,
  ) {
    add(const OnboardingCompleted());
  }

  FutureOr<void> _onOnboardingGenreToggled(
    OnboardingGenreToggled event,
    Emitter<OnboardingState> emit,
  ) {
    final selectedGenres = List<String>.from(state.selectedGenres);
    if (selectedGenres.contains(event.genre)) {
      selectedGenres.remove(event.genre);
    } else {
      selectedGenres.add(event.genre);
    }
    emit(state.copyWith(selectedGenres: selectedGenres));
  }

  FutureOr<void> _onOnboardingCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(isCompleted: true));
    // TODO: Navigate to main app - will be handled in the UI layer
  }
}
