import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_response_model.dart';
import 'package:equatable/equatable.dart';

abstract class AddSchoolState extends Equatable {
  const AddSchoolState();

  @override
  List<Object?> get props => [];
}

class AddSchoolInitial extends AddSchoolState {}

class AddSchoolLoading extends AddSchoolState {}

class AddSchoolErrorState extends AddSchoolState {
  final String message;

  const AddSchoolErrorState(this.message);

  @override
  List<Object?> get props => [message];
}

class AddSchoolSuccess extends AddSchoolState {
  final SaveSchoolResponseModel saveSchoolResponseModel;

  const AddSchoolSuccess(this.saveSchoolResponseModel);

  @override
  List<Object?> get props => [saveSchoolResponseModel];
}
