import 'package:injectable/injectable.dart';

import '../../../../data.dart';

@LazySingleton()
class AppApiService {
  AppApiService(
    this._noneAuthAppServerApiClient,
    this._authAppServerApiClient,
  );
  final NoneAuthAppServerApiClient _noneAuthAppServerApiClient;
  final AuthAppServerApiClient _authAppServerApiClient;

  Future<DataResponse<ApiAuthResponseData>?> login({
    required String email,
    required String password,
  }) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/v1/auth/login',
      body: {
        'email': email,
        'password': password,
      },
      decoder: (json) =>
          ApiAuthResponseData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<void> logout() async {
    await _authAppServerApiClient.request(
      method: RestMethod.post,
      path: '/v1/auth/logout',
    );
  }

  Future<DataResponse<ApiAuthResponseData>?> register({
    required String username,
    required String email,
    required String password,
    required int gender,
  }) async {
    return _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/v1/auth/register',
      body: {
        'username': username,
        'gender': gender,
        'email': email,
        'password': password,
        'password_confirmation': password,
      },
      decoder: (json) =>
          ApiAuthResponseData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<void> forgotPassword(String email) async {
    await _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/v1/auth/forgot-password',
      body: {
        'email': email,
      },
    );
  }

  Future<void> resetPassword({
    required String token,
    required String email,
    required String password,
  }) async {
    await _noneAuthAppServerApiClient.request(
      method: RestMethod.post,
      path: '/v1/auth/reset-password',
      body: {
        'token': token,
        'email': email,
        'password': password,
        'password_confirmation': password,
      },
    );
  }

  Future<DataListResponse<ApiWatchListData>?> getWatchList({
    required int page,
  }) async {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: 'watchlist/movies',
      queryParameters: {
        'page': page,
        'sort_by': 'created_at.desc',
        'language': 'en-US',
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          ApiWatchListData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<ApiRelatedListData>?> getRelatedList({
    required int page,
  }) async {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: 'rated/movies',
      queryParameters: {
        'page': page,
        'sort_by': 'created_at.asc',
        'language': 'en-US',
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          ApiRelatedListData.fromJson(json as Map<String, dynamic>),
    );
  }

  Future<DataListResponse<ApiFavoriteListData>?> getFavoriteList({
    required int page,
  }) async {
    return _authAppServerApiClient.request(
      method: RestMethod.get,
      path: 'favorite/movies',
      queryParameters: {
        'page': page,
        'sort_by': 'created_at.asc',
        'language': 'en-US',
      },
      successResponseMapperType: SuccessResponseMapperType.dataJsonArray,
      decoder: (json) =>
          ApiFavoriteListData.fromJson(json as Map<String, dynamic>),
    );
  }
}
