import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../app.dart';
import 'bloc/splash.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SplashPageState();
  }
}

class _SplashPageState extends BasePageState<SplashPage, SplashBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(SplashPageInitiated());
  }

  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        color: AppColors.current.primaryColor,
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Center(
                child: Assets.raw.movieLogo.svg(
                  width: Dimens.d87.responsive(),
                  height: Dimens.d75.responsive(),
                  colorFilter: ColorFilter.mode(
                    AppColors.current.textPrimary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: Dimens.d56.responsive()),
                child: Text(
                  'Version 1.0.1',
                  style: AppTextStyles.subtextSm(
                    color: AppColors.current.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
