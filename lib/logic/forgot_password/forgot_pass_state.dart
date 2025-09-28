import 'package:equatable/equatable.dart';

abstract class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();

  @override
  List<Object?> get props => [];
}

class ForgotPasswordInitial extends ForgotPasswordState {}

class ForgotPasswordOtpResend extends ForgotPasswordState {
  final String title;
  final String msg;
  final String reqId;

  const ForgotPasswordOtpResend(this.title, this.msg, this.reqId);

  @override
  List<Object?> get props => [title, msg, reqId];
}

class ForgotPasswordLoading extends ForgotPasswordState {}


class ForgotPasswordSuccess extends ForgotPasswordState {
  final String title;
  final String msg;
  final bool canPop;

  const ForgotPasswordSuccess(this.title, this.msg, this.canPop);

  @override
  List<Object?> get props => [title, msg, canPop];
}

class ForgotPasswordError extends ForgotPasswordState {
  final String errorTitle;
  final String errorMsg;

  const ForgotPasswordError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}
