import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class SaveIsDarkModeUseCase
    extends BaseFutureUseCase<SaveIsDarkModeInput, SaveIsDarkModeOutput> {
  SaveIsDarkModeUseCase(this._repository);

  final AppRepository _repository;

  @protected
  @override
  Future<SaveIsDarkModeOutput> buildUseCase(SaveIsDarkModeInput input) async {
    await _repository.saveIsDarkMode(input.isDarkMode);

    return SaveIsDarkModeOutput();
  }
}

class SaveIsDarkModeInput extends BaseInput {
  final bool isDarkMode;

  SaveIsDarkModeInput({
    required this.isDarkMode,
  });
}

class SaveIsDarkModeOutput extends BaseOutput {}
