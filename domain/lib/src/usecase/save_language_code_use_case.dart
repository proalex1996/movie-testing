import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class SaveLanguageCodeUseCase
    extends BaseFutureUseCase<SaveLanguageCodeInput, SaveLanguageCodeOutput> {
  const SaveLanguageCodeUseCase(this._repository);

  final AppRepository _repository;

  @protected
  @override
  Future<SaveLanguageCodeOutput> buildUseCase(
      SaveLanguageCodeInput input) async {
    await _repository.saveLanguageCode(input.languageCode);

    return SaveLanguageCodeOutput();
  }
}

class SaveLanguageCodeInput extends BaseInput {
  final LanguageCode languageCode;
  SaveLanguageCodeInput({
    required this.languageCode,
  });
}

class SaveLanguageCodeOutput extends BaseOutput {}
