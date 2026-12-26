import 'package:education_hub_web_app/features/super_admin/add_school/domain/usecases/add_school_usecase.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/presentation/bloc/add_school_event.dart';
import 'package:education_hub_web_app/features/super_admin/add_school/presentation/bloc/add_school_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddSchoolBloc extends Bloc<AddSchoolEvent, AddSchoolState> {
  final AddSchoolUseCase addSchoolUseCase;

  AddSchoolBloc(this.addSchoolUseCase) : super(AddSchoolInitial()) {
    on<SaveSchoolEvent>(saveSchool);
  }

  Future<void> saveSchool(
    SaveSchoolEvent event,
    Emitter<AddSchoolState> emit,
  ) async {
    emit(AddSchoolLoading());

    try {
      final result = await addSchoolUseCase.saveSchool(
        saveSchoolRequestModel: event.saveSchoolRequestModel,
      );

      emit(AddSchoolSuccess(result));
    } catch (e) {
      emit(AddSchoolErrorState(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}
