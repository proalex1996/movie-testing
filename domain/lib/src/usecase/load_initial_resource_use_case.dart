import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain.dart';

@Injectable()
class LoadInitialResourceUseCase extends BaseSyncUseCase<
    LoadInitialResourceInput, LoadInitialResourceOutput> {
  const LoadInitialResourceUseCase(this._repository);

  final AppRepository _repository;

  @protected
  @override
  LoadInitialResourceOutput buildUseCase(LoadInitialResourceInput input) {
    final initialRoutes = [
      _repository.isLoggedIn ? InitialAppRoute.main : InitialAppRoute.onboarding
    ];

    return LoadInitialResourceOutput(initialRoutes: initialRoutes);
  }
}

class LoadInitialResourceInput extends BaseInput {}

class LoadInitialResourceOutput extends BaseOutput {
  final List<InitialAppRoute> initialRoutes;
  LoadInitialResourceOutput({
    required this.initialRoutes,
  });
}
