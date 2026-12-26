import 'package:education_hub_web_app/features/super_admin/school_dashboard/domain/usecases/school_page_usecase.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/presentation/bloc/school_page_event.dart';
import 'package:education_hub_web_app/features/super_admin/school_dashboard/presentation/bloc/school_page_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SchoolPageBloc extends Bloc<SchoolPageEvent, SchoolPageState> {
  final SchoolPageUseCase schoolPageUseCase;

  SchoolPageBloc(this.schoolPageUseCase) : super(SchoolPageInitial()) {
    on<GetSchoolListEvent>(getSchoolList);
    on<GetTokenEvent>(getToken);
  }

  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<void> getToken(
    GetTokenEvent event,
    Emitter<SchoolPageState> emit,
  ) async {
    emit(SchoolPageLoading());

    try {
      // Simulate token retrieval
      final token = await storage.read(key: 'access_token');

      emit(TokenSuccess(token));
    } catch (e) {
      emit(SchoolPageErrorState(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> getSchoolList(
    GetSchoolListEvent event,
    Emitter<SchoolPageState> emit,
  ) async {
    emit(SchoolPageLoading());

    try {
      final schoolList = await schoolPageUseCase(token: event.token);

      emit(SchoolPageSuccess(schoolList));
    } catch (e) {
      emit(SchoolPageErrorState(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}
