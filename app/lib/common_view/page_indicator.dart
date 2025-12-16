import 'package:flutter/material.dart';

import '../app.dart';

class PageIndicator extends StatelessWidget {
  final int currentPage;
  final int pageCount;

  const PageIndicator({
    required this.currentPage,
    super.key,
    this.pageCount = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        pageCount,
        (index) => Container(
          width: Dimens.d52.responsive(),
          height: Dimens.d4.responsive(),
          margin: EdgeInsets.only(
            right: index < pageCount - 1 ? Dimens.d5.responsive() : 0,
          ),
          decoration: BoxDecoration(
            color: currentPage == index
                ? AppColors.current.primaryColor
                : const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(Dimens.d2.responsive()),
          ),
        ),
      ),
    );
  }
}
