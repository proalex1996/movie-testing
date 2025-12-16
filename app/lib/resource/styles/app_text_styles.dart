// ignore_for_file: avoid_hard_coded_text_style
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

import '../../app.dart';

/// AppTextStyle format as follows:
/// s[fontSize][fontWeight][Color]

class AppTextStyles {
  AppTextStyles._();
  static const _defaultLetterSpacing = 0.005;

  static const _baseTextStyle = TextStyle(
    letterSpacing: _defaultLetterSpacing,
  );

  static TextStyle largeTitle({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d32.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d44
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d32.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle heading1({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d28.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d38
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d28.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle heading2({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d24.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d33
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d24.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle heading3({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d20.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d27
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d20.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle heading4({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d18.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d25
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d18.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle bodyIg({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d17.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.normal,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d23
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d17.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle bodyIgBold({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d17.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d23
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d17.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle body({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d15.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.normal,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d21
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d15.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle bodyBold({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d15.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d21
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d15.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle button({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d15.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d21
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d15.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle subtext({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d13.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.normal,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d18
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d13.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle subtextBold({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d13.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d18
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d13.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle subtextSm({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d12.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.normal,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d18
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d12.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle subtextSmBold({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(TextStyle(
        fontSize:
            Dimens.d12.responsive(tablet: tablet, ultraTablet: ultraTablet),
        fontWeight: FontWeight.bold,
        color: color ?? AppColors.current.textPrimary,
        height: Dimens.d18
            .responsive(
              tablet: tablet,
              ultraTablet: ultraTablet,
            )
            .toFigmaHeight(
              Dimens.d12.responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              ),
            ),
      ));

  static TextStyle subtextXs({
    double? tablet,
    double? ultraTablet,
    Color? color,
  }) =>
      _baseTextStyle.merge(
        TextStyle(
          fontSize:
              Dimens.d10.responsive(tablet: tablet, ultraTablet: ultraTablet),
          fontWeight: FontWeight.normal,
          color: color ?? AppColors.current.textPrimary,
          letterSpacing: 0.002,
          height: Dimens.d14
              .responsive(
                tablet: tablet,
                ultraTablet: ultraTablet,
              )
              .toFigmaHeight(
                Dimens.d10.responsive(
                  tablet: tablet,
                  ultraTablet: ultraTablet,
                ),
              ),
        ),
      );
}
