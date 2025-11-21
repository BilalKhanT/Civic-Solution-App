import 'dart:developer';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/config/local/preferences/secure_preferences.dart';
import 'package:civic_solution_mobile/data/models/api/request/check_cnic_request.dart';
import 'package:civic_solution_mobile/data/models/api/request/login_request.dart';
import 'package:civic_solution_mobile/data/models/api/request/send_otp_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/check_cnic_response.dart';
import 'package:civic_solution_mobile/data/models/api/response/login_response.dart';
import 'package:civic_solution_mobile/data/models/ui/forgot_pass_data.dart';
import 'package:civic_solution_mobile/data/repositories/forgot_password/forgot_pass_repo.dart';
import 'package:civic_solution_mobile/data/repositories/login/login_repo.dart';
import 'package:civic_solution_mobile/logic/login/login_state.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import '../../data/models/api/response/send_otp_response.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final LoginRepository loginRepo = LoginRepository();
  final ForgotPasswordRepository forgotPassRepo = ForgotPasswordRepository();
  final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  final cnicController = TextEditingController();
  final passController = TextEditingController();

  final cnicFocusNode = FocusNode();
  final passFocusNode = FocusNode();

  bool showPasswordField = false;

  void emitInitial() {
    clearControllers();
    emit(LoginLoading(showPasswordField));
    emit(LoginInitial());
  }

  void emitPasswordState() {
    emit(LoginLoading(showPasswordField));
    emit(LoginPassword());
  }

  Future<String> getDeviceId() async {
    try {
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        return androidInfo.id;
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        return iosInfo.identifierForVendor ?? 'unknown-ios-device';
      } else {
        return 'unknown-device-id';
      }
    } catch (e) {
      log('Error getting device ID: ${e.toString()}');
      return 'fallback-device-id';
    }
  }

  Future<void> checkCnic() async {
    showPasswordField = false;
    emit(LoginLoading(showPasswordField));
    try {
      final CnicCheckResponse response = await loginRepo.checkResidentCnic(
        CnicCheckRequest(cnicNumber: cnicController.text.trim()),
      );
      if (response.success && response.isProfileComplete != null) {
        if (!response.isProfileComplete!) {
          emit(
            FirstLogin(
              cnicController.text.trim(),
              'Setup Profile',
              'Please setup your profile and password, this is a one time step',
            ),
          );
          clearControllers();
        } else {
          emit(LoginPassword());
        }
      } else {
        emit(
          LoginError(
            'Cnic Verification Failed',
            response.message ?? 'Failed to verify cnic, please try again',
            showPasswordField,
          ),
        );
      }
    } catch (e) {
      log('Login Check Cnic Error: ${e.toString()}');
      emit(
        LoginError(
          'Cnic Verification Failed',
          'Something went wrong, please try again',
          showPasswordField,
        ),
      );
    }
  }

  Future<void> login() async {
    showPasswordField = true;
    emit(LoginLoading(showPasswordField));
    try {
      final deviceId = await getDeviceId();
      final LoginResponse response = await loginRepo.loginResident(
        LoginRequest(
          cnicNumber: cnicController.text.trim(),
          password: passController.text.trim(),
          deviceId: deviceId,
        ),
      );
      if (response.success &&
          response.token != null &&
          response.token!.isNotEmpty &&
          response.user != null) {
        await SecurePreferences.instance.setToken(response.token ?? '');
        await SecurePreferences.instance.setUserId(response.user?.id ?? '');
        SecurePreferences.instance.setIsLoggedIn(true);
        SecurePreferences.instance.setUserName(
          '${response.user?.firstName ?? ''} ${response.user?.lastName ?? ''}',
        );
        SecurePreferences.instance.setHouse(response.user?.house.number ?? '');
        SecurePreferences.instance.setCardDate(response.user?.createdAt ?? '');
        SecurePreferences.instance.setRole(response.user?.role ?? '');
        clearControllers();
        emit(
          LoginSuccess('Login Success', 'You have been successfully logged in'),
        );
      } else {
        emit(
          LoginError(
            'Login Failed',
            response.message ?? 'Invalid credentials, please try again',
            showPasswordField,
          ),
        );
      }
    } catch (e) {
      log('Login Login User Error: ${e.toString()}');
      emit(
        LoginError(
          'Login Failed',
          'Something went wrong, please try again',
          showPasswordField,
        ),
      );
    }
  }

  Future<void> sendOtp() async {
    showPasswordField = true;
    emit(LoginLoading(showPasswordField));
    try {
      final SendOtpResponse response = await forgotPassRepo.sendResidentOtp(
        SendOtpRequest(cnicNumber: cnicController.text.trim()),
      );
      if (response.success &&
          response.requestId != null &&
          response.contactValue != null) {
        emit(
          ForgotPassword(
            ForgotPasswordData(
              reqId: response.requestId!,
              cnicNumber: cnicController.text.trim(),
              contact: response.contactValue!,
            ),
            'OTP Sent Successfully',
            'Otp has been sent to ${response.contactValue}',
          ),
        );
      } else {
        emit(
          LoginError(
            'OTP Failed',
            response.message ?? 'Failed to sent otp, please try again',
            showPasswordField,
          ),
        );
      }
    } catch (e) {
      log('Login Send OTP Error: ${e.toString()}');
      emit(
        LoginError(
          'Otp Failed',
          'Something went wrong, please try again',
          showPasswordField,
        ),
      );
    }
  }

  void clearControllers() {
    cnicController.clear();
    passController.clear();
    showPasswordField = false;
  }
}
