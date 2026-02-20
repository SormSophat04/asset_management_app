import 'package:asset/src/core/api/api_endpoint.dart';
import 'package:dio/dio.dart';

class ApiProvider {
  Dio dio = createDio();
  String _token = '';

  ApiProvider._internal();

  static final _singleton = ApiProvider._internal();

  factory ApiProvider({String? baseUrl, String? token}) {
    if (token != null) _singleton._token = token;
    return _singleton;
  }

  static Dio createDio() {
    var timeout = const Duration(milliseconds: 30000);
    var dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoint.baseUrl,
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    dio.interceptors.addAll({ErrorInterceptor(dio)});
    return dio;
  }

  Future<Response> get(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    if (_token.isNotEmpty) await setUserAccessToken(_token);
    return await dio.get(url, queryParameters: queryParameters);
  }

  Future<Response> post(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    if (_token.isNotEmpty) await setUserAccessToken(_token);
    return await dio.post(
      url,
      queryParameters: queryParameters,
      data: body,
      options: options,
    );
  }

  Future<Response> patch(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (_token.isNotEmpty) await setUserAccessToken(_token);
    return await dio.patch(url, queryParameters: queryParameters, data: body);
  }

  Future<Response> put(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (_token.isNotEmpty) await setUserAccessToken(_token);
    return await dio.put(url, queryParameters: queryParameters, data: body);
  }

  Future<Response> delete(
    String url, {
    body,
    Map<String, dynamic>? queryParameters,
  }) async {
    if (_token.isNotEmpty) await setUserAccessToken(_token);
    return await dio.delete(url, queryParameters: queryParameters, data: body);
  }

  Future<void> setUserAccessToken(String accessToken) async {
    if (accessToken.isNotEmpty) {
      dio.options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $accessToken',
      };
    }
  }
}

class ErrorInterceptor extends Interceptor {
  final Dio dio;

  ErrorInterceptor(this.dio);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print("err.response ${err}");
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        throw ConnectionTimeOutException(err.requestOptions);
      case DioExceptionType.sendTimeout:
        throw SendTimeOutException(err.requestOptions);
      case DioExceptionType.receiveTimeout:
        throw ReceiveTimeOutException(err.requestOptions);
      case DioExceptionType.badResponse:
        switch (err.response?.statusCode) {
          case 400:
            throw BadRequestException(err.requestOptions);
          case 401:
            throw UnauthorizedException(err.requestOptions);
          case 404:
            throw NotFoundException(err.requestOptions);
          case 409:
            throw ConflictException(err.requestOptions);
          case 500:
            throw InternalServerErrorException(err.requestOptions);
        }
        break;
      case DioExceptionType.cancel:
        // TODO: Handle this case.
        break;
      case DioExceptionType.unknown:
        throw SomeThingWentWrongException(err.requestOptions);
      case DioExceptionType.badCertificate:
        // TODO: Handle this case.
        break;
      case DioExceptionType.connectionError:
        throw NoInternetConnectionException(err.requestOptions);
    }
    return handler.next(err);
  }
}

class ConnectionTimeOutException extends DioException {
  ConnectionTimeOutException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Connection Timed out, Please try again';
  }
}

class SendTimeOutException extends DioException {
  SendTimeOutException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Send Timed out, Please try again';
  }
}

class ReceiveTimeOutException extends DioException {
  ReceiveTimeOutException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Receive Timed out, Please try again';
  }
}

//**********-----STATUS CODE ERROR HANDLERS--------**********

class BadRequestException extends DioException {
  BadRequestException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Invalid request';
  }
}

class InternalServerErrorException extends DioException {
  InternalServerErrorException(RequestOptions r, {this.messageErr})
    : super(requestOptions: r);
  final String? messageErr;

  @override
  String toString() {
    return messageErr ??
        'Internal server error occurred, please try again later.';
  }
}

class ConflictException extends DioException {
  ConflictException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Conflict occurred';
  }
}

class UnauthorizedException extends DioException {
  UnauthorizedException(RequestOptions r, {this.messageErr})
    : super(requestOptions: r);
  final String? messageErr;

  @override
  String toString() {
    return messageErr ?? 'Access denied';
  }
}

class NotFoundException extends DioException {
  NotFoundException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'The requested information could not be found';
  }
}

class NoInternetConnectionException extends DioException {
  NoInternetConnectionException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'No internet connection detected, please try again.';
  }
}

class SomeThingWentWrongException extends DioException {
  SomeThingWentWrongException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Something went wrong, please try again';
  }
}
