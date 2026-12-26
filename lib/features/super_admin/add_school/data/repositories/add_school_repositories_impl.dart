import 'package:education_hub_web_app/features/super_admin/add_school/data/datasources/add_school_datasource.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_request_model.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_response_model.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/domain/repositories/add_school_repository.dart';

class AddSchoolRepositoryImpl implements AddSchoolRepository {
  final AddSchoolDataSource addSchoolDataSource;

  AddSchoolRepositoryImpl(this.addSchoolDataSource);

  @override
  Future<SaveSchoolResponseModel> saveSchool({
    required SaveSchoolRequestModel saveSchoolRequestModel,
  }) async {
    final result = await addSchoolDataSource.saveSchool(
      saveSchoolRequestModel: saveSchoolRequestModel,
    );

    return result;
  }
}
