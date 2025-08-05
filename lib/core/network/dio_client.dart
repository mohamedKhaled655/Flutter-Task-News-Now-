
import 'package:dio/dio.dart';
import 'package:news_flutter/core/utils/app_constants.dart';

class DioClient {
 
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );


  Future<Response> getData({required String endPoint, Map<String, dynamic>? query}) async {
     final response = await _dio.get(endPoint, queryParameters: query);
    return response;
  }


}