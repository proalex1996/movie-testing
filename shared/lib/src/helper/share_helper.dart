import 'dart:ui';

import 'package:share_plus/share_plus.dart';

class ShareHelper {
  const ShareHelper._();

  static Future<ShareResult> shareFile(
    String path, {
    String? subject,
    String? text,
    Rect? sharePositionOrigin,
    List<String>? fileNameOverrides,
  }) async {
    return await Share.shareXFiles(
      [XFile(path)],
      subject: subject,
      text: text,
      fileNameOverrides: fileNameOverrides,
    );
  }

  static Future<ShareResult> shareUri(Uri uri) async {
    return await Share.shareUri(uri);
  }

  static Future<ShareResult> share(
    String text, {
    String? subject,
  }) async {
    return await Share.share(text, subject: subject);
  }
}
