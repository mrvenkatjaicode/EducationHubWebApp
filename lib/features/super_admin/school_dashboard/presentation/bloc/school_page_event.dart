import 'package:equatable/equatable.dart';

abstract class SchoolPageEvent extends Equatable {
  const SchoolPageEvent();

  @override
  List<Object?> get props => [];
}

class GetTokenEvent extends SchoolPageEvent {
  const GetTokenEvent();

  @override
  List<Object?> get props => [];
}

class GetSchoolListEvent extends SchoolPageEvent {
  final String token;

  const GetSchoolListEvent(this.token);

  @override
  List<Object?> get props => [token];
}
