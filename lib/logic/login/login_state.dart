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

class LoginSuccess extends LoginState {}

class LoginError extends LoginState {
  final String errorMsg;

  const LoginError(this.errorMsg);

  @override
  List<Object?> get props => [errorMsg];
}
