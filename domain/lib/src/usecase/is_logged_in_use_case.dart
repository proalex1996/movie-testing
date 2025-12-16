import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class IsLoggedInUseCase
    extends BaseSyncUseCase<IsLoggedInInput, IsLoggedInOutput> {
  const IsLoggedInUseCase(this._repository);

  final AppRepository _repository;

  @protected
  @override
  IsLoggedInOutput buildUseCase(IsLoggedInInput input) {
    return IsLoggedInOutput(isLoggedIn: _repository.isLoggedIn);
  }
}

class IsLoggedInInput extends BaseInput {}

class IsLoggedInOutput extends BaseOutput {
  final bool isLoggedIn;
  IsLoggedInOutput({
    this.isLoggedIn = false,
  });
}
