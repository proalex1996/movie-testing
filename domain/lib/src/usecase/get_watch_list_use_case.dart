import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class GetWatchListUseCase
    extends BaseFutureUseCase<GetWatchListInput, GetWatchListOutput> {
  const GetWatchListUseCase(this._repository);

  final MovieRepository _repository;

  @protected
  @override
  Future<GetWatchListOutput> buildUseCase(GetWatchListInput input) async {
    final watchList = await _repository.getWatchList(page: input.page);

    return GetWatchListOutput(watchList: watchList);
  }
}

class GetWatchListInput extends BaseInput {
  final int page;

  const GetWatchListInput({
    required this.page,
  });
}

class GetWatchListOutput extends BaseOutput {
  final List<WatchList> watchList;

  const GetWatchListOutput({
    required this.watchList,
  });
}
