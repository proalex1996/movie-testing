import '../../../app.dart';

abstract class SplashEvent extends BaseBlocEvent {
  const SplashEvent();
}

class SplashPageInitiated extends SplashEvent {}
