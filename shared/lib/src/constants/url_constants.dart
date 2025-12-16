import '../../shared.dart';

class UrlConstants {
  const UrlConstants._();

  /// Url
  static const termUrl = 'https://www.chatwork.com/';

  /// Path
  static const settingsPath = '/mypage/settings';

  static String get appApiBaseUrl {
    switch (EnvConstants.flavor) {
      case Flavor.develop:
        return 'https://api.themoviedb.org/3/account/22558484/';
      case Flavor.qa:
        return 'https://api.themoviedb.org/3/account/22558484/';
      case Flavor.production:
        return 'https://api.themoviedb.org/3/account/22558484/';
    }
  }
}
