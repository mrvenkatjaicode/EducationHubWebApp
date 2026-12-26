import 'package:education_hub_web_app/features/super_admin/school_dashboard/data/model/school_list_response_model.dart';
import 'package:equatable/equatable.dart';

abstract class SchoolPageState extends Equatable {
  const SchoolPageState();

  @override
  List<Object?> get props => [];
}

class SchoolPageInitial extends SchoolPageState {}

class SchoolPageLoading extends SchoolPageState {}

class TokenSuccess extends SchoolPageState {
  final String? token;

  const TokenSuccess(this.token);

  @override
  List<Object?> get props => [token];
}

class SchoolPageSuccess extends SchoolPageState {
  final List<SchoolListResponse> schoolList;

  const SchoolPageSuccess(this.schoolList);

  @override
  List<Object?> get props => [schoolList];
}

class SchoolPageErrorState extends SchoolPageState {
  final String message;

  const SchoolPageErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
