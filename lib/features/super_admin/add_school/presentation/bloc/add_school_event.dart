import 'package:education_hub_web_app/features/super_admin/add_school/data/model/save_school_request_model.dart';
import 'package:equatable/equatable.dart';

abstract class AddSchoolEvent extends Equatable {
  const AddSchoolEvent();

  @override
  List<Object?> get props => [];
}

class SaveSchoolEvent extends AddSchoolEvent {
  final SaveSchoolRequestModel saveSchoolRequestModel;

  const SaveSchoolEvent({required this.saveSchoolRequestModel});
}
