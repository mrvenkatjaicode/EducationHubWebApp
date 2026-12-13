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

  static final AuthRepositoryImpl authRepository = AuthRepositoryImpl(
    authRemoteDataSource,
  );

  static final LoginUseCase loginUseCase = LoginUseCase(authRepository);

  static AuthBloc createAuthBloc() {
    return AuthBloc(loginUseCase);
  }
}
