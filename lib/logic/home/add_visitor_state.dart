import 'package:civic_solution_mobile/data/models/ui/visitor_ui_model.dart';
import 'package:equatable/equatable.dart';

abstract class AddVisitorState extends Equatable {
  const AddVisitorState();

  @override
  List<Object?> get props => [];
}

class AddVisitorInitial extends AddVisitorState {}

class AddVisitorLoading extends AddVisitorState {}

class AddVisitorForm extends AddVisitorState {}

class AddVisitorSuccess extends AddVisitorState {
  final String title;
  final String msg;
  final VisitorUiModel visitor;

  const AddVisitorSuccess(this.title, this.msg, this.visitor);

  @override
  List<Object?> get props => [title, msg, visitor];
}

class AddVisitorError extends AddVisitorState {
  final String errorTitle;
  final String errorMsg;

  const AddVisitorError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}
