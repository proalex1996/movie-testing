import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class GetRelatedListUseCase
    extends BaseFutureUseCase<GetRelatedListInput, GetRelatedListOutput> {
  const GetRelatedListUseCase(this._repository);

  final MovieRepository _repository;

  @protected
  @override
  Future<GetRelatedListOutput> buildUseCase(GetRelatedListInput input) async {
    final relatedList = await _repository.getRelatedList(page: input.page);

    return GetRelatedListOutput(relatedList: relatedList);
  }
}

class GetRelatedListInput extends BaseInput {
  final int page;

  const GetRelatedListInput({
    required this.page,
  });
}

class GetRelatedListOutput extends BaseOutput {
  final List<RelatedList> relatedList;

  const GetRelatedListOutput({
    required this.relatedList,
  });
}
