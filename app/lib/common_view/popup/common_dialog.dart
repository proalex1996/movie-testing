import 'package:flutter/cupertino.dart';
import 'package:resources/resources.dart';

import '../../app.dart';

class CommonDialog extends StatelessWidget {
  const CommonDialog({
    this.commonPopupType = PopupType.confirm,
    this.actions = const <PopupButton>[],
    this.title,
    this.message,
    super.key,
  });

  const CommonDialog.info({
    List<PopupButton> actions = const <PopupButton>[],
    String? title,
    String? message,
    Key? key,
  }) : this(
          commonPopupType: PopupType.confirm,
          actions: actions,
          title: title,
          message: message,
          key: key,
        );
  const CommonDialog.alert({
    List<PopupButton> actions = const <PopupButton>[],
    String? title,
    String? message,
    Key? key,
  }) : this(
          commonPopupType: PopupType.confirm,
          actions: actions,
          title: title,
          message: message,
          key: key,
        );

  final PopupType commonPopupType;
  final List<PopupButton> actions;
  final String? title;
  final String? message;

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      actions: actions.map(
        (e) {
          return CupertinoDialogAction(
            onPressed: e.onPressed?.function,
            child: Text(
              e.text ?? S.current.ok,
              style: AppTextStyles.button(
                color: AppColors.current.textPrimary,
              ),
            ),
          );
        },
      ).toList(growable: false),
      title: Column(
        children: [
          // Assets.images.icInfo.svg(
          //   colorFilter: ColorFilter.mode(
          //     AppColors.current.textDangerHighlight,
          //     BlendMode.srcIn,
          //   ),
          // ),
          const SizedBox(height: 8),
          if (title != null) ...[
            Text(
              title ?? '',
              style: AppTextStyles.bodyIgBold(),
            )
          ],
        ],
      ),
      content: message != null
          ? Text(
              message ?? '',
              style: AppTextStyles.subtext(),
            )
          : null,
    );
  }
}
