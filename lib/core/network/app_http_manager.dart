import 'package:dio/dio.dart';
import 'dart:io' show HttpHeaders;

import '../../data/models/error_response.dart';
import '../constant/api.dart';
import '../error/failure.dart';

const timeout = Duration(seconds: 60);

class AppHttpManager {
  final Dio _dio;

  AppHttpManager({required String baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: timeout,
          sendTimeout: timeout,
          receiveTimeout: timeout,
        ),
      ) {
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );

    // Добавляем Interceptor для автоматической установки токена
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.headers['Authorization'] =
              'Bearer 92d5a09666fb50f548acfffeaf66948f355e516e830cc74f3f3e92086583cdaf';

          return handler.next(options);
        },
        onError: (err, handler) {
          return handler.next(err);
        },
      ),
    );
  }

  Future postFormData({
    required String url,
    required FormData body,
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) async {
    final headers0 = await _headerBuilder(headers, isFile: true);
    return _performRequest(
      method: 'POST',
      url: url,
      data: body,
      query: query,
      headers: headers0,
      contentType: Headers.formUrlEncodedContentType,
    );
  }

  Future get({
    required String url,
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) async {
    final headers0 = await _headerBuilder(headers);
    print('Api Get request url $url, with $query');
    return _performRequest(
      method: 'GET',
      url: url,
      query: query,
      headers: headers0,
      contentType: Headers.jsonContentType,
    );
  }

  Future post({
    required String url,
    required Map body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) async {
    final headers0 = await _headerBuilder(headers);
    print('Api Post request url $url, with $body');
    return _performRequest(
      method: 'POST',
      url: url,
      data: body,
      query: query,
      headers: headers0,
      contentType: Headers.jsonContentType,
    );
  }

  Future<dynamic> postAvatar({
    required String url,
    required FormData body,
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) async {
    final headers0 = await _headerBuilder(headers);

    return _performRequest(
      method: 'POST',
      url: url,
      data: body,
      query: query,
      headers: headers0,
      contentType: Headers.formUrlEncodedContentType,
    );
  }

  Future<dynamic> put({
    required String url,
    required Map body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
  }) async {
    final headers0 = await _headerBuilder(headers);
    return _performRequest(
      method: 'PUT',
      url: url,
      data: body,
      query: query,
      headers: headers0,
      contentType: Headers.jsonContentType,
    );
  }

  Future<dynamic> delete({
    required String url,
    required Map<String, dynamic> query,
    Map<String, String>? headers,
  }) async {
    final headers0 = await _headerBuilder(headers);
    return _performRequest(
      method: 'DELETE',
      url: url,
      query: query,
      headers: headers0,
      contentType: Headers.jsonContentType,
    );
  }

  Future<Map<String, String>> _headerBuilder(
    Map<String, String>? headers, {
    bool isFile = false,
  }) async {
    final _headers = <String, String>{
      HttpHeaders.acceptCharsetHeader: !isFile
          ? 'application/json'
          : 'multipart/form-data',
      HttpHeaders.acceptHeader: 'application/json',
    };

    if (headers != null) {
      _headers.addAll(headers);
    }
    return _headers;
  }

  String _queryBuilder(String path, Map<String, dynamic>? query) {
    final buffer = StringBuffer(baseUrl + path);
    if (query != null && query.isNotEmpty) {
      buffer.write('?');
      bool first = true;
      query.forEach((key, value) {
        if (!first) buffer.write('&');
        buffer.write('$key=$value');
        first = false;
      });
    }
    return buffer.toString();
  }

  Future<dynamic> _performRequest({
    required String method,
    required String url,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    dynamic data,
    String? contentType,
  }) async {
    try {
      final response = await _dio.request(
        _queryBuilder(url, query),
        options: Options(
          method: method,
          headers: headers,
          contentType: contentType,
          sendTimeout: timeout,
          receiveTimeout: timeout,
        ),
        data: data,
      );
      return response;
    } on DioException catch (e) {
      if (e.response != null) {
        final ErrorModel errorResponse = ErrorModel.fromJson(e.response!.data);
        if (e.response!.statusCode == 401 || e.response!.statusCode == 403) {
          throw CredentialFailure(errorResponse.getErrorsText());
        } else {
          throw ServerFailure(errorResponse.getErrorsText());
        }
      } else {
        throw ServerFailure.fromDioError(e);
      }
    }
  }
}
