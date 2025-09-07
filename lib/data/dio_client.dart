import 'package:free2play/data/api_constants.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  final Dio _dio;

  DioClient() : _dio = Dio() {
    _dio.options
      ..baseUrl = ApiConstants.baseURL
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30)
      ..headers = {
        'Content-Type': 'application/json',
        'Ocp-Apim-Subscription-Key': ApiConstants.subscriptionkey,
        'X-Cid': 'aliv',
      };

    _dio.interceptors.add(PrettyDioLogger());
    _dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: false,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        return handler.next(e);
      },
    ));
  }

  Future<Response> get(String url, String apiUrl,
      {Map<String, dynamic>? queryParameters, String? sport}) async {
    try {
      final sportConfig =
          sport != null ? ApiConstants.sportConfigs[sport] : null;
      final baseUrl = apiUrl;
      final requestUrl = url.startsWith('http') ? url : '$baseUrl$url';

      final headers = {
        'Content-Type': 'application/json',
        'Ocp-Apim-Subscription-Key':
            sportConfig?.subscriptionKey ?? ApiConstants.subscriptionkey,
        'X-Cid': 'aliv',
      };

      final response = await _dio.get(
        requestUrl,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> post(String url,
      {dynamic data,
      Map<String, dynamic>? queryParameters,
      String? sport}) async {
    try {
      final sportConfig =
          sport != null ? ApiConstants.sportConfigs[sport] : null;
      final baseUrl = sportConfig?.baseUrl ?? ApiConstants.baseURL;
      final requestUrl = url.startsWith('http') ? url : '$baseUrl$url';

      final headers = {
        'Content-Type': 'application/json',
        'Ocp-Apim-Subscription-Key':
            sportConfig?.subscriptionKey ?? ApiConstants.subscriptionkey,
        'X-Cid': 'aliv',
      };

      final response = await _dio.post(
        requestUrl,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
