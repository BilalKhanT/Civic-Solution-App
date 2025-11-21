import 'package:equatable/equatable.dart';

abstract class VisitorState extends Equatable {
  const VisitorState();

  @override
  List<Object?> get props => [];
}

class VisitorInitial extends VisitorState {}

class VisitorLoading extends VisitorState {}

class VisitorLoaded extends VisitorState {
  // final List<VisitorResponse> visitors;
  //
  // const VisitorLoaded(this.visitors);
  //
  // @override
  // List<Object?> get props => [visitors];
}

class VisitorEmpty extends VisitorState {}

class VisitorError extends VisitorState {
  final String errorTitle;
  final String errorMsg;

  const VisitorError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}
