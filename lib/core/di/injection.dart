import 'package:education_hub_web_app/features/super_admin/add_school/data/datasources/add_school_datasource.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/data/repositories/add_school_repositories_impl.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/domain/usecases/add_school_usecase.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/presentation/bloc/add_school_bloc.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/datasources/school_page_datasource.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/repositories/school_page_repository_impl.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/domain/usecases/school_page_usecase.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/presentation/bloc/school_page_bloc.dart';

import '../../features/authentication/data/datasources/auth_remote_datasource.dart';
import '../../features/authentication/data/repositories/auth_repository_impl.dart';
import '../../features/authentication/domain/usecases/login_usecase.dart';
import '../../features/authentication/presentation/bloc/auth_bloc.dart';
import '../network/dio_client.dart';

class Injection {
  static final DioClient dioClient = DioClient();

  static final AuthRemoteDataSource authRemoteDataSource = AuthRemoteDataSource(
    dioClient,
  );
  static final SchoolPageRemoteDataSource schoolPageRemoteDataSource =
      SchoolPageRemoteDataSource(dioClient);

  static final AddSchoolDataSource addSchoolDataSource = AddSchoolDataSource(
    dioClient,
  );

  static final AuthRepositoryImpl authRepository = AuthRepositoryImpl(
    authRemoteDataSource,
  );
  static final SchoolPageRepositoryImpl schoolPageRepositoryImpl =
      SchoolPageRepositoryImpl(schoolPageRemoteDataSource);

  static final AddSchoolRepositoryImpl addSchoolRepositoryImpl =
      AddSchoolRepositoryImpl(addSchoolDataSource);

  static final LoginUseCase loginUseCase = LoginUseCase(authRepository);

  static final SchoolPageUseCase schoolPageUseCase = SchoolPageUseCase(
    schoolPageRepositoryImpl,
  );

  static final AddSchoolUseCase addSchoolUseCase = AddSchoolUseCase(
    addSchoolRepositoryImpl,
  );

  static AuthBloc createAuthBloc() {
    return AuthBloc(loginUseCase);
  }

  static SchoolPageBloc getSchoolPageBloc() {
    return SchoolPageBloc(schoolPageUseCase);
  }

  static AddSchoolBloc addSchoolBloc() {
    return AddSchoolBloc(addSchoolUseCase);
  }
}
