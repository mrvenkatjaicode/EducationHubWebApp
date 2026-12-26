import 'package:dio/dio.dart';
import 'package:education_hub_web_app/core/constants/api_constants.dart';
import 'package:education_hub_web_app/core/network/dio_client.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/model/school_list_response_model.dart';

class SchoolPageRemoteDataSource {
  final DioClient dioClient;

  SchoolPageRemoteDataSource(this.dioClient);

  Future<List<SchoolListResponse>> getSchoolList({
    required String token,
  }) async {
    try {
      final response = await dioClient.dio.get(
        ApiConstants.getSchoolList,
        // options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      return schoolListResponseFromJson(response.data);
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
