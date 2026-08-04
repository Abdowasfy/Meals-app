import 'package:dio/dio.dart';
import 'package:meals_app/networking/api_helper.dart';

class ApiService {
  static Future<Response> get({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await DioHelper.dio.get(endpoint, queryParameters: queryParameters);
  }

  static Future<Response> post({
    required String endpoint,
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await DioHelper.dio.post(
      endpoint,
      data: data,
      queryParameters: queryParameters,
    );
  }
}
