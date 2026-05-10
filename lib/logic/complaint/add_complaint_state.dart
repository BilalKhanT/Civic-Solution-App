import 'package:civic_solution_mobile/data/models/ui/complaint_ui_model.dart';
import 'package:equatable/equatable.dart';

abstract class AddComplaintState extends Equatable {
  const AddComplaintState();

  @override
  List<Object?> get props => [];
}

class AddComplaintInitial extends AddComplaintState {}

class AddComplaintLoading extends AddComplaintState {}

class AddComplaintForm extends AddComplaintState {}

class AddComplaintSuccess extends AddComplaintState {
  final ComplaintUiModel complaint;

  const AddComplaintSuccess(this.complaint);

  @override
  List<Object?> get props => [complaint];
}

class AddComplaintError extends AddComplaintState {
  final String errorTitle;
  final String errorMsg;

  const AddComplaintError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}
