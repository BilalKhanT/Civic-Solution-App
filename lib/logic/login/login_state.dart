import 'package:civic_solution_mobile/data/models/ui/forgot_pass_data.dart';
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
  final String title;
  final String msg;

  const FirstLogin(this.cnic, this.title, this.msg);

  @override
  List<Object?> get props => [cnic, title, cnic];
}

class LoginPassword extends LoginState {}

class LoginSuccess extends LoginState {
  final String title;
  final String msg;

  const LoginSuccess(this.title, this.msg);

  @override
  List<Object?> get props => [title, msg];
}

class ForgotPassword extends LoginState {
  final ForgotPasswordData data;
  final String alertTitle;
  final String alertMsg;

  const ForgotPassword(this.data, this.alertTitle, this.alertMsg);

  @override
  List<Object?> get props => [data, alertTitle, alertMsg];
}

class LoginError extends LoginState {
  final String errorTitle;
  final String errorMsg;
  final bool showPass;

  const LoginError(this.errorTitle, this.errorMsg, this.showPass);

  @override
  List<Object?> get props => [errorTitle, errorMsg, showPass];
}
