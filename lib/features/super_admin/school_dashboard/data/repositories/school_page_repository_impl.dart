import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/datasources/school_page_datasource.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/model/school_list_response_model.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/domain/repositories/school_page_repository.dart';

class SchoolPageRepositoryImpl implements SchoolPageRepository {
  final SchoolPageRemoteDataSource schoolPageRemoteDataSource;

  SchoolPageRepositoryImpl(this.schoolPageRemoteDataSource);

  @override
  Future<List<SchoolListResponse>> getSchoolList({
    required String token,
  }) async {
    final result = await schoolPageRemoteDataSource.getSchoolList(token: token);

    return result;
  }
}
