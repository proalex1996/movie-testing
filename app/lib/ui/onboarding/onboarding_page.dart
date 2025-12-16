import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app.dart';
import 'bloc/onboarding.dart';
import '../../common_view/onboarding_screen1.dart';
import '../../common_view/onboarding_screen2.dart';

@RoutePage()
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _OnboardingPageState();
  }
}

class _OnboardingPageState
    extends BasePageState<OnboardingPage, OnboardingBloc> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    bloc.add(const OnboardingPageInitiated());
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget buildPage(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listenWhen: (previous, current) =>
          previous.currentPage != current.currentPage ||
          previous.isCompleted != current.isCompleted,
      listener: (context, state) {
        if (state.isCompleted) {
          navigator.replaceAll([const AppRouteInfo.home()]);
        } else if (state.currentPage != _pageController.page?.round()) {
          _pageController.animateToPage(
            state.currentPage,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      },
      buildWhen: (previous, current) =>
          previous.currentPage != current.currentPage ||
          previous.selectedGenres != current.selectedGenres,
      builder: (context, state) {
        return Scaffold(
          body: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              OnboardingScreen1(
                onNext: () => bloc.add(const OnboardingNextPressed()),
                onSkip: () => bloc.add(const OnboardingSkipPressed()),
                currentPage: state.currentPage,
              ),
              OnboardingScreen2(
                onNext: () => bloc.add(const OnboardingNextPressed()),
                onSkip: () => bloc.add(const OnboardingSkipPressed()),
                currentPage: state.currentPage,
                selectedGenres: state.selectedGenres,
                onGenreToggle: (genre) =>
                    bloc.add(OnboardingGenreToggled(genre: genre)),
              ),
            ],
          ),
        );
      },
    );
  }
}
