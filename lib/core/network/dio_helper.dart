import 'package:dio/dio.dart';
import 'package:final_project/core/network/app_end_points.dart';

class DioHelper {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppEndPoints.baseUrl,
      receiveDataWhenStatusError: true,
    ),
  );

  static Future<Response> getResponse({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.get(
      endpoint,
      queryParameters: queryParameters,
    );
  }


  static Future<Response> postResponse({
    required String endpoint,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.post(
      endpoint,
      data: data,
      queryParameters: queryParameters,
    );
  }
}
