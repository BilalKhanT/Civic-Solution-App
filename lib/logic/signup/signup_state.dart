import 'package:equatable/equatable.dart';

abstract class SignupState extends Equatable {
  const SignupState();

  @override
  List<Object?> get props => [];
}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  final String title;
  final String msg;

  const SignupSuccess(this.title, this.msg);

  @override
  List<Object?> get props => [title, msg];
}

class SignupError extends SignupState {
  final String errorTitle;
  final String errorMsg;

  const SignupError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}

