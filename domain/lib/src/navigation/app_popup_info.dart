import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared/shared.dart';

part 'app_popup_info.freezed.dart';

/// dialog, bottomsheet
@freezed
class AppPopupInfo with _$AppPopupInfo {
  const factory AppPopupInfo.infoDialog({
    @Default('') String title,
    @Default('') String message,
    Func0<void>? onPressed,
  }) = _InfoDialog;

  const factory AppPopupInfo.alertDialog({
    @Default('') String title,
    @Default('') String message,

    /// This [leftAction]'s default value is navigation.pop()
    Func0<void>? leftAction,

    /// This [rightTitle]'s default value is navigation.pop()
    Func0<void>? rightAction,

    /// This [leftTitle]'s default value is 'Cancel'
    String? leftTitle,

    /// This [rightTitle]'s default value is 'OK'
    String? rightTitle,
  }) = _AlertDialog;
}
