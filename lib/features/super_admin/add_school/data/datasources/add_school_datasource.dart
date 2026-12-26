import 'package:dio/dio.dart';
import 'package:education_hub_web_app/core/constants/api_constants.dart';
import 'package:education_hub_web_app/core/network/dio_client.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_request_model.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_response_model.dart';

class AddSchoolDataSource {
  final DioClient dioClient;

  AddSchoolDataSource(this.dioClient);

  Future<SaveSchoolResponseModel> saveSchool({
    required SaveSchoolRequestModel saveSchoolRequestModel,
  }) async {
    try {
      final response = await dioClient.dio.post(
        ApiConstants.saveSchool,
        data: saveSchoolRequestModel.toJson(),
      );

      final result = SaveSchoolResponseModel.fromJson(response.data);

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
