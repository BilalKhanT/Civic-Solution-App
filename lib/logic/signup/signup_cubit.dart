import 'dart:developer';
import 'dart:io';
import 'package:civic_solution_mobile/data/models/api/request/set_profile_request.dart';
import 'package:civic_solution_mobile/data/repositories/signup/signup_repo.dart';
import 'package:civic_solution_mobile/logic/signup/signup_state.dart';
import 'package:bloc/bloc.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import '../../config/local/preferences/secure_preferences.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit() : super(SignupInitial());

  final SignupRepository signupRepo = SignupRepository();
  final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();

  final FocusNode phoneNode = FocusNode();
  final FocusNode emailNode = FocusNode();
  final FocusNode passNode = FocusNode();
  final FocusNode confirmPassNode = FocusNode();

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

  Future<void> signUpUser(String cnicNumber) async {
    emit(SignupLoading());
    try {
      log('Signup Cubit: Setting up profile for CNIC $cnicNumber');
      final deviceId = await getDeviceId();
      log('Device ID obtained: $deviceId');

      final request = SetProfileRequest(
        email: emailController.text.trim(),
        password: passController.text.trim(),
        phoneNumber: phoneController.text.trim(),
        deviceID: deviceId,
      );

      final response = await signupRepo.setProfile(request, cnicNumber);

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
        emit(
          SignupSuccess(
            'Profile Setup Complete',
            response.message ?? 'Your profile has been set up successfully!',
          ),
        );
      } else {
        String errorTitle = 'Profile Setup Failed';
        String errorMessage =
            response.message ?? 'Failed to set up profile, please try again';
        emit(SignupError(errorTitle, errorMessage));
      }
    } catch (e) {
      log('Signup User Error: ${e.toString()}');
      emit(
        SignupError(
          'Profile Setup Error',
          'An error occurred while setting up your profile, please try again.',
        ),
      );
    }
  }

  @override
  Future<void> close() {
    emailController.dispose();
    phoneController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    phoneNode.dispose();
    emailNode.dispose();
    passNode.dispose();
    confirmPassNode.dispose();
    return super.close();
  }
}
