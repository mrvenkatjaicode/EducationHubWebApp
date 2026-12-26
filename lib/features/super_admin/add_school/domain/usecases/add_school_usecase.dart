import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_request_model.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_response_model.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/domain/repositories/add_school_repository.dart';

class AddSchoolUseCase {
  final AddSchoolRepository addSchoolRepository;

  AddSchoolUseCase(this.addSchoolRepository);

  Future<SaveSchoolResponseModel> saveSchool({
    required SaveSchoolRequestModel saveSchoolRequestModel,
  }) {
    return addSchoolRepository.saveSchool(
      saveSchoolRequestModel: saveSchoolRequestModel,
    );
  }
}
