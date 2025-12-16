import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class GetFavoriteListUseCase
    extends BaseFutureUseCase<GetFavoriteListInput, GetFavoriteListOutput> {
  const GetFavoriteListUseCase(this._repository);

  final MovieRepository _repository;

  @protected
  @override
  Future<GetFavoriteListOutput> buildUseCase(GetFavoriteListInput input) async {
    final favoriteList = await _repository.getFavoriteList(page: input.page);

    return GetFavoriteListOutput(favoriteList: favoriteList);
  }
}

class GetFavoriteListInput extends BaseInput {
  final int page;

  const GetFavoriteListInput({
    required this.page,
  });
}

class GetFavoriteListOutput extends BaseOutput {
  final List<FavoriteList> favoriteList;

  const GetFavoriteListOutput({
    required this.favoriteList,
  });
}
