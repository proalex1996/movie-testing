/***
import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resources/resources.dart';
import 'package:shared/shared.dart';

import '../../app.dart';
import '../../common_view/paged_view/loading_view/common_paged_shimmer_loading.dart';
import '../../shared_view/transaction_history_list_view.dart';
import 'bloc/transaction_history.dart';

@RoutePage()
class TransactionHistoryPage extends StatefulWidget {
  const TransactionHistoryPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TransactionHistoryPageState();
  }
}

class _TransactionHistoryPageState
    extends BasePageState<TransactionHistoryPage, TransactionHistoryBloc> {
  late final _pagingController =
      CommonPagingController<TransactionHistoryItem>()..disposeBy(disposeBag);

  @override
  void initState() {
    super.initState();
    bloc.add(const TransactionHistoryPageInitiated());
    _pagingController.listen(
      onLoadMore: () => bloc.add(const TransactionHistoryLoadMoreRequested()),
    );
  }

  @override
  Widget buildPageListeners({required Widget child}) {
    return MultiBlocListener(
      listeners: [
        BlocListener<TransactionHistoryBloc, TransactionHistoryState>(
          listenWhen: (previous, current) =>
              previous.transactionHistory != current.transactionHistory,
          listener: (context, state) {
            if (state.transactionHistory != null) {
              _pagingController.appendLoadMoreOutput(state.transactionHistory!);
            }
          },
        ),
        BlocListener<TransactionHistoryBloc, TransactionHistoryState>(
          listenWhen: (previous, current) =>
              previous.loadTransactionHistoryException !=
              current.loadTransactionHistoryException,
          listener: (context, state) {
            _pagingController.error = state.loadTransactionHistoryException;
          },
        ),
      ],
      child: child,
    );
  }

  @override
  Widget buildPage(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: CommonScaffold(
        headerBackgroundImage: Assets.images.imgHeaderBackground,
        extendBodyBehindAppBar: false,
        appBar: CommonAppBar(
          systemOverlayStyle: UiConstants.systemUiOverlayDark,
          leadingIconColor: AppColors.current.textReversed,
          backgroundColor: Colors.transparent,
        ),
        body: BlocBuilder<TransactionHistoryBloc, TransactionHistoryState>(
          buildWhen: (previous, current) =>
              previous.transactionHistory != current.transactionHistory ||
              previous.isShimmerLoading != current.isShimmerLoading,
          builder: (context, state) {
            final allItems = _pagingController.pagingController.itemList ?? [];
            final groupedTransactions = allItems.groupByMonthYear(
              monthLocale: S.current.month,
              yearLocale: S.current.year,
            );
            return SafeArea(
              bottom: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: Dimens.d16.responsive()),
                    child: Text(
                      S.current.transactionHistory,
                      style: AppTextStyles.heading1(
                        color: AppColors.current.textReversed,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: Dimens.d16.responsive(),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.fromLTRB(
                        Dimens.d16.responsive(),
                        Dimens.d16.responsive(),
                        Dimens.d16.responsive(),
                        0,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.current.surfacePrimary,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(
                            Dimens.d24.responsive(),
                          ),
                        ),
                      ),
                      child: Column(
                        children: [
                          Flexible(
                            child: RefreshIndicator(
                              onRefresh: () async {
                                final completer = Completer<void>();
                                bloc.add(TransactionHistoryRefreshRequested(
                                    completer: completer));

                                return completer.future;
                              },
                              child: state.isShimmerLoading &&
                                      state.transactionHistory?.data.isEmpty !=
                                          false
                                  ? const CommonPagedListViewLoader()
                                  : TransactionHistoryListView(
                                      pagingController: _pagingController,
                                      groupedTransactions: groupedTransactions,
                                      isShimmerLoading: state.isShimmerLoading,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
***/