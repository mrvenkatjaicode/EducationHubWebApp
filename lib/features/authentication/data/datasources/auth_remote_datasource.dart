import 'package:dio/dio.dart';
import 'package:education_hub_web_app/core/constants/api_constants.dart';
import 'package:education_hub_web_app/core/network/dio_client.dart';
import 'package:education_hub_web_app/features/authentication/data/models/login_response_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSource(this.dioClient);

  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<LoginResponseModel> login({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await dioClient.dio.post(
        ApiConstants.login,
        data: {'phone': phone, 'password': password},
      );

      final result = LoginResponseModel.fromJson(response.data);

      // Store authentication token.
      await storage.write(key: 'access_token', value: result.accessToken);

      await storage.write(key: 'token_type', value: result.tokenType);

      return result;
    } on DioException catch (e) {
      final responseData = e.response?.data;

      String message = 'Something went wrong. Please try again.';

      if (responseData is Map) {
        message =
            responseData['detail']?.toString() ??
            responseData['message']?.toString() ??
            message;
      }

      throw Exception(message);
    }
  }
}
