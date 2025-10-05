import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/data/models/api/request/reset_password_request.dart';
import 'package:civic_solution_mobile/data/models/api/request/verify_otp_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/reset_password_response.dart';
import 'package:civic_solution_mobile/data/models/api/response/verify_otp_response.dart';
import 'package:civic_solution_mobile/data/repositories/forgot_password/forgot_pass_repo.dart';
import 'package:civic_solution_mobile/logic/forgot_password/forgot_pass_state.dart';
import 'package:flutter/cupertino.dart';
import '../../data/models/api/request/send_otp_request.dart';
import '../../data/models/api/response/send_otp_response.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit() : super(ForgotPasswordInitial());

  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();

  final FocusNode passNode = FocusNode();
  final FocusNode confirmPassNode = FocusNode();

  bool buttonDisabled = true;

  final ForgotPasswordRepository forgotPassRepo = ForgotPasswordRepository();

  Future<void> resendOtp(String cnic) async {
    emit(ForgotPasswordInitial());
    try {
      final SendOtpResponse response = await forgotPassRepo.sendResidentOtp(
        SendOtpRequest(cnicNumber: cnic),
      );
      if (response.success &&
          response.requestId != null &&
          response.contactValue != null) {
        emit(
          ForgotPasswordOtpResend(
            'OTP Sent Successfully',
            'Otp has been sent to ${response.contactValue}',
            response.requestId!,
          ),
        );
      } else {
        emit(
          ForgotPasswordError(
            'OTP Failed',
            response.message ?? 'Failed to sent otp, please try again',
          ),
        );
      }
    } catch (e) {
      log('Forgot Password Send OTP Error: ${e.toString()}');
      emit(
        ForgotPasswordError(
          'Otp Failed',
          'Something went wrong, please try again',
        ),
      );
    }
  }

  Future<void> verifyOtp(String cnic, String reqId, String code) async {
    if (buttonDisabled) {
      emit(ForgotPasswordInitial());
      try {
        VerifyOtpResponse response = await forgotPassRepo.verifyResidentOtp(
          VerifyOtpRequest(cnicNumber: cnic, code: code, requestId: reqId),
        );
        if (response.success) {
          buttonDisabled = false;
          emit(
            ForgotPasswordSuccess(
              'Otp Verified',
              response.message ?? 'Your otp has been verified successfully',
              false,
            ),
          );
        } else {
          emit(
            ForgotPasswordError(
              'Otp Verification Failed',
              response.message ?? 'Failed to verify otp, please try again',
            ),
          );
        }
      } catch (e) {
        log('Forgot Password Verify OTP Error: ${e.toString()}');
        emit(
          ForgotPasswordError(
            'Otp Verification Failed',
            'Something went wrong, please try again',
          ),
        );
      }
    }
  }

  Future<void> resetPassword(String cnic, String reqId) async {
    emit(ForgotPasswordLoading());
    try {
      ResetPasswordResponse response = await forgotPassRepo
          .resetResidentPassword(
            ResetPasswordRequest(
              cnicNumber: cnic,
              newPassword: passController.text.trim(),
              requestId: reqId,
            ),
          );
      if (response.success) {
        emit(
          ForgotPasswordSuccess(
            'Password Reset Successfully',
            response.message ?? 'Your password has been reset successfully',
            true,
          ),
        );
      } else {
        emit(
          ForgotPasswordError(
            'Password Reset Failed',
            response.message ?? 'Failed to reset password, please try again',
          ),
        );
      }
    } catch (e) {
      log('Forgot Password Reset Password Error: ${e.toString()}');
      emit(
        ForgotPasswordError(
          'Password Reset Failed',
          'Something went wrong, please try again',
        ),
      );
    }
  }

  @override
  Future<void> close() {
    passController.dispose();
    confirmPassController.dispose();
    passNode.dispose();
    confirmPassNode.dispose();
    return super.close();
  }
}
