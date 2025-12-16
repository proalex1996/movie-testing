import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../domain.dart';

@Injectable()
class GetInitialAppDataUseCase
    extends BaseSyncUseCase<GetInitialAppDataInput, GetInitialAppDataOutput> {
  const GetInitialAppDataUseCase(this._repository);

  final AppRepository _repository;

  @protected
  @override
  GetInitialAppDataOutput buildUseCase(GetInitialAppDataInput input) {
    return GetInitialAppDataOutput(
      isDarkMode: _repository.isDarkMode,
      isLoggedIn: _repository.isLoggedIn,
      languageCode: _repository.languageCode,
    );
  }
}

class GetInitialAppDataInput extends BaseInput {}

class GetInitialAppDataOutput extends BaseOutput {
  final bool isLoggedIn;
  final bool isDarkMode;
  final LanguageCode languageCode;
  GetInitialAppDataOutput({
    this.isLoggedIn = false,
    this.isDarkMode = false,
    this.languageCode = LanguageCode.en,
  });
}
