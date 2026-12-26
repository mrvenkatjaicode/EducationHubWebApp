import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_request_model.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_response_model.dart';

abstract class AddSchoolRepository {
  Future<SaveSchoolResponseModel> saveSchool({
    required SaveSchoolRequestModel saveSchoolRequestModel,
  });
}
