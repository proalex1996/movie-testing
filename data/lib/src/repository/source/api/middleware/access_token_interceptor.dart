import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import 'package:shared/shared.dart';
import '../../../../../data.dart';

@Injectable()
class AccessTokenInterceptor extends BaseInterceptor {
  AccessTokenInterceptor(this._appPreferences);

  final AppPreferences _appPreferences;

  @override
  int get priority => BaseInterceptor.accessTokenPriority;

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    const token =
        'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJiNTkzMzRlMGYxMjg1YTMwMjI3NzVjMjIyOGQ5NDliZiIsIm5iZiI6MTc2NTg1OTkzNi4yNDk5OTk4LCJzdWIiOiI2OTQwZTI2MDA4OWU3MmFiNWFjZmVjMmQiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.PzeiLleAapcC8ihZwf25vFNWUKE_bXebcLSjbbikLbE';
    if (token.isNotEmpty) {
      options.headers[ServerRequestResponseConstants.basicAuthorization] =
          '${ServerRequestResponseConstants.bearer} $token';
    }

    handler.next(options);
  }
}
