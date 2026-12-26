import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/model/school_list_response_model.dart';

abstract class SchoolPageRepository {
  Future<List<SchoolListResponse>> getSchoolList({required String token});
}
