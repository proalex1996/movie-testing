import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app.dart';
import 'bloc/home.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends BasePageState<HomePage, HomeBloc> {
  @override
  void initState() {
    super.initState();
    bloc.add(const HomePageInitiated());
  }

  @override
  Widget buildPage(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121011),
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          buildWhen: (previous, current) =>
              previous.watchList != current.watchList ||
              previous.relatedList != current.relatedList ||
              previous.favoriteList != current.favoriteList,
          builder: (context, state) {
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimens.d20.responsive(),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: Dimens.d62.responsive()),
                        HomeHeader(
                          userName: 'Sarthak',
                          location: 'Karangamal',
                          onSearchPressed: _onSearchPressed,
                          onProfilePressed: _onProfilePressed,
                          onLocationPressed: _onLocationPressed,
                        ),
                        SizedBox(height: Dimens.d20.responsive()),
                        HeroBanner(
                          onWatchTrailerPressed: _onWatchTrailerPressed,
                          favoriteList: state.favoriteList,
                        ),
                        SizedBox(height: Dimens.d20.responsive()),
                        TrendingSection(
                          onBookPressed: _onBookPressed,
                          relatedList: state.relatedList,
                        ),
                        SizedBox(height: Dimens.d20.responsive()),
                        RecommendedSection(
                          onSeeAllPressed: _onSeeAllPressed,
                          onMoviePressed: _onMoviePressed,
                          watchList: state.watchList,
                        ),
                        SizedBox(height: Dimens.d20.responsive()),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _onSearchPressed() {
    // TODO: Navigate to search page
  }

  void _onProfilePressed() {
    // TODO: Navigate to profile page
  }

  void _onLocationPressed() {
    // TODO: Show location picker
  }

  void _onWatchTrailerPressed() {
    // TODO: Play trailer
  }

  void _onBookPressed() {
    // TODO: Navigate to booking
  }

  void _onSeeAllPressed() {
    // TODO: Navigate to all movies
  }

  void _onMoviePressed(int index) {
    // TODO: Navigate to movie details
  }

  void _onFilterPressed() {
    // TODO: Show filter options
  }
}
