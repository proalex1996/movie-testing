import 'package:domain/domain.dart';

import '../../../base/bloc/base_bloc_event.dart';

abstract class AppEvent extends BaseBlocEvent {
  const AppEvent();
}

class IsLoggedInStatusChanged extends AppEvent {
  final bool isLoggedIn;

  IsLoggedInStatusChanged({
    required this.isLoggedIn,
  });
}

class AppThemeChanged extends AppEvent {
  final bool isDarkTheme;

  AppThemeChanged({
    required this.isDarkTheme,
  });
}

class AppLanguageChanged extends AppEvent {
  final LanguageCode languageCode;

  AppLanguageChanged({
    required this.languageCode,
  });
}

class AppInitiated extends AppEvent {}
