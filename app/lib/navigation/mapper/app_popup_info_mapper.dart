import 'package:domain/domain.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';

import '../../app.dart';

@LazySingleton(as: BasePopupInfoMapper)
class AppPopupInfoMapper extends BasePopupInfoMapper {
  @override
  Widget map(AppPopupInfo appPopupInfo, AppNavigator navigator) {
    return appPopupInfo.when(
      infoDialog: (title, message, onPressed) {
        return CommonDialog.info(
          title: title,
          message: message,
          actions: [
            PopupButton(
              text: S.current.cancel,
              onPressed: Func0(() => navigator.pop()),
            ),
            PopupButton(
              text: S.current.retry,
              isDefault: true,
              onPressed: onPressed ?? Func0(() => navigator.pop()),
            ),
          ],
          // message: message,
        );
      },
      alertDialog: (
        title,
        message,
        leftAction,
        rightAction,
        leftTitle,
        rightTitle,
      ) {
        return CommonDialog.alert(
          title: title,
          message: message,
          actions: [
            PopupButton(
              text: leftTitle ?? S.current.cancel,
              onPressed: leftAction ?? Func0(() => navigator.pop()),
            ),
            PopupButton(
              text: rightTitle ?? S.current.ok,
              isDefault: true,
              onPressed: rightAction ?? Func0(() => navigator.pop()),
            ),
          ],
        );
      },
    
    );
  }
}
