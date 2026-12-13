
import 'package:education_hub_web_app/features/authentication/data/models/login_response_model.dart';

abstract class AuthRepository {
  Future<LoginResponseModel> login({required String phone, required String password});
}
