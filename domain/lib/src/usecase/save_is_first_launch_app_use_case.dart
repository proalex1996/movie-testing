import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class SaveIsFirstLaunchAppUseCase extends BaseFutureUseCase<
    SaveIsFirstLaunchAppInput, SaveIsFirstLaunchAppOutput> {
  SaveIsFirstLaunchAppUseCase(this._repository);

  final AppRepository _repository;

  @protected
  @override
  Future<SaveIsFirstLaunchAppOutput> buildUseCase(
      SaveIsFirstLaunchAppInput input) async {
    await _repository.saveIsFirstLaunchApp(input.isFirstLaunchApp);

    return SaveIsFirstLaunchAppOutput();
  }
}

class SaveIsFirstLaunchAppInput extends BaseInput {
  final bool isFirstLaunchApp;
  SaveIsFirstLaunchAppInput({
    required this.isFirstLaunchApp,
  });
}

class SaveIsFirstLaunchAppOutput extends BaseOutput {}
