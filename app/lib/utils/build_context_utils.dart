import 'package:flutter/material.dart';

import '../resource/dimens/app_dimen.dart';
import '../resource/dimens/dimens.dart';

extension BuildContextExt on BuildContext {
  bool get hasNotch => MediaQuery.of(this).viewPadding.bottom > 0;

  double get normalBottomPadding => hasNotch ? 0 : Dimens.d16.responsive();

  double get safeAreaBottomPadding => hasNotch
      ? MediaQuery.of(this).viewPadding.bottom
      : Dimens.d16.responsive();
}
