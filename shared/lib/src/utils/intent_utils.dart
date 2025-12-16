import 'package:url_launcher/url_launcher.dart';

class IntentUtils {
  static Future<bool> openBrowserURL({
    required String url,
    bool inApp = false,
  }) async {
    return await canLaunchUrl(Uri(scheme: url))
        ? await launchUrl(
            Uri(
              scheme: url,
            ),
            mode: inApp
                ? LaunchMode.inAppWebView
                : LaunchMode.externalApplication,
          )
        : false;
  }
}
