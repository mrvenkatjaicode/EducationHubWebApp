import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/model/school_list_response_model.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/domain/repositories/school_page_repository.dart';

class SchoolPageUseCase {
  final SchoolPageRepository schoolPageRepository;

  SchoolPageUseCase(this.schoolPageRepository);

  Future<List<SchoolListResponse>> call({required String token}) {
    return schoolPageRepository.getSchoolList(token: token);
  }
}
