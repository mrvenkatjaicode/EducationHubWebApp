import 'package:education_hub_web_app/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:education_hub_web_app/features/authentication/data/models/login_response_model.dart';
import 'package:education_hub_web_app/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<LoginResponseModel> login({required String phone, required String password}) async {
    final result = await remoteDataSource.login(
      phone: phone,
      password: password,
    );

    return result;
  }
}
