import 'package:dio/dio.dart';
import 'package:education_hub_web_app/core/constants/api_constants.dart';
import 'package:education_hub_web_app/core/constants/app_constants.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (AppConstants.token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer ${AppConstants.token}';
          }

          handler.next(options);
        },
      ),
    );
  }
}
