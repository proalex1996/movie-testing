import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'splash.dart';

@Injectable()
class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  SplashBloc() : super(const SplashState()) {
    on<SplashPageInitiated>(
      _onSplashPageInitiated,
      transformer: debounceTime(
          duration: const Duration(
        seconds: 2,
      )),
    );
  }

  FutureOr<void> _onSplashPageInitiated(
    SplashPageInitiated event,
    Emitter<SplashState> emit,
  ) {
    return runBlocCatching(action: () async {
      await Future.delayed(const Duration(seconds: 3));
      await navigator.replace(const AppRouteInfo.onboarding());
    });
  }
}
