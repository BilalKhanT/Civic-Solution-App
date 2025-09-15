import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {
  final bool showPass;

  const LoginLoading(this.showPass);

  @override
  List<Object?> get props => [showPass];
}

class FirstLogin extends LoginState {
  final String cnic;

  const FirstLogin(this.cnic);

  @override
  List<Object?> get props => [cnic];
}

class LoginPassword extends LoginState {}

class LoginSuccess extends LoginState {
  final String title;
  final String msg;

  const LoginSuccess(this.title, this.msg);

  @override
  List<Object?> get props => [title, msg];
}

class ForgotPassword extends LoginState {}

class LoginError extends LoginState {
  final String errorTitle;
  final String errorMsg;
  final bool showPass;

  const LoginError(this.errorMsg, this.errorTitle, this.showPass);

  @override
  List<Object?> get props => [errorTitle, errorMsg, showPass];
}
