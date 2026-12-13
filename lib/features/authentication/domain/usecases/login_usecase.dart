import 'package:education_hub_web_app/features/authentication/data/models/login_response_model.dart';

import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<LoginResponseModel> call({required String phone, required String password}) {
    return repository.login(phone: phone, password: password);
  }
}
