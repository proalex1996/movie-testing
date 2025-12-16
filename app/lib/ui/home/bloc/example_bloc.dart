
/***
library transaction_history_bloc;

import 'dart:async';

import 'package:domain/domain.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../app.dart';
import 'transaction_history.dart';

@Injectable()
class TransactionHistoryBloc
    extends BaseBloc<TransactionHistoryEvent, TransactionHistoryState> {
  TransactionHistoryBloc(this._getTransactionHistoryUseCase)
      : super(const TransactionHistoryState()) {
    on<TransactionHistoryPageInitiated>(
      _onTransactionHistoryPageInitiated,
      transformer: log(),
    );

    on<TransactionHistoryPageTabChanged>(
      _onTransactionHistoryPageTabChanged,
      transformer: log(),
    );

    on<TransactionHistoryLoadMoreRequested>(
      _onTransactionHistoryLoadMoreRequested,
      transformer: log(),
    );

    on<TransactionHistoryRefreshRequested>(
      _onTransactionHistoryRefreshRequested,
      transformer: log(),
    );
  }

  final GetTransactionHistoryUseCase _getTransactionHistoryUseCase;

  FutureOr<void> _onTransactionHistoryPageInitiated(
    TransactionHistoryPageInitiated event,
    Emitter<TransactionHistoryState> emit,
  ) async {
    await _getTransactionHistory(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async =>
          emit(state.copyWith(isShimmerLoading: false)),
    );
  }

  void _onTransactionHistoryPageTabChanged(
    TransactionHistoryPageTabChanged event,
    Emitter<TransactionHistoryState> emit,
  ) {
    emit(state.copyWith(currentTab: event.index));
  }

  FutureOr<void> _onTransactionHistoryLoadMoreRequested(
    TransactionHistoryLoadMoreRequested event,
    Emitter<TransactionHistoryState> emit,
  ) async {
    await _getTransactionHistory(
      emit: emit,
      isInitialLoad: false,
    );
  }

  FutureOr<void> _onTransactionHistoryRefreshRequested(
    TransactionHistoryRefreshRequested event,
    Emitter<TransactionHistoryState> emit,
  ) async {
    await _getTransactionHistory(
      emit: emit,
      isInitialLoad: true,
      doOnSubscribe: () async => emit(state.copyWith(isShimmerLoading: true)),
      doOnSuccessOrError: () async {
        emit(state.copyWith(isShimmerLoading: false));

        if (!event.completer.isCompleted) {
          event.completer.complete();
        }
      },
    );
  }

  Future<void> _getTransactionHistory({
    required Emitter<TransactionHistoryState> emit,
    required bool isInitialLoad,
    Future<void> Function()? doOnSubscribe,
    Future<void> Function()? doOnSuccessOrError,
  }) async {
    return runBlocCatching(
      action: () async {
        emit(state.copyWith(loadTransactionHistoryException: null));
        final output = await _getTransactionHistoryUseCase.execute(
          const GetTransactionHistoryInput(size: 20),
          isInitialLoad,
        );
        emit(state.copyWith(transactionHistory: output));
      },
      doOnError: (e) async {
        emit(state.copyWith(loadTransactionHistoryException: e));
      },
      doOnSubscribe: doOnSubscribe,
      doOnSuccessOrError: doOnSuccessOrError,
      handleLoading: false,
      maxRetries: 3,
    );
  }
}
***/