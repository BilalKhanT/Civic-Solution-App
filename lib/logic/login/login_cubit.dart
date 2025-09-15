import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/data/models/api/request/check_cnic_request.dart';
import 'package:civic_solution_mobile/data/models/api/request/login_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/check_cnic_response.dart';
import 'package:civic_solution_mobile/data/models/api/response/login_response.dart';
import 'package:civic_solution_mobile/data/repositories/login/login_repo.dart';
import 'package:civic_solution_mobile/logic/login/login_state.dart';
import 'package:flutter/material.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final LoginRepository loginRepo = LoginRepository();

  final cnicController = TextEditingController();
  final passController = TextEditingController();

  final cnicFocusNode = FocusNode();
  final passFocusNode = FocusNode();

  void emitInitial() {
    emit(const LoginLoading(false));
    emit(LoginInitial());
  }

  Future<void> checkCnic() async {
    emit(LoginLoading(false));
    try {
      final CnicCheckResponse response = await loginRepo.checkResidentCnic(
        CnicCheckRequest(cnicNumber: cnicController.text.trim()),
      );
      if (response.success && response.isProfileComplete != null) {
        if (!response.isProfileComplete!) {
          emit(FirstLogin(cnicController.text.trim()));
          clearControllers();
        } else {
          emit(LoginPassword());
        }
      } else {
        emit(
          LoginError(
            'Cnic Verification Failed',
            response.message ?? 'Failed to verify cnic, please try again',
            false,
          ),
        );
      }
    } catch (e) {
      log('Login Check Cnic Error: ${e.toString()}');
      emit(
        LoginError(
          'Cnic Verification Failed',
          'Something went wrong, please try again',
          false,
        ),
      );
    }
  }

  Future<void> login() async {
    emit(LoginLoading(true));
    try {
      final LoginResponse response = await loginRepo.loginResident(
        LoginRequest(
          cnicNumber: cnicController.text.trim(),
          password: passController.text.trim(),
          deviceId: '12345',
        ),
      );
      if (response.success) {
        clearControllers();
        emit(
          LoginSuccess('Login Success', 'You have been successfully logged in'),
        );
      } else {
        emit(
          LoginError(
            'Login Failed',
            response.message ?? 'Invalid credentials, please try again',
            true,
          ),
        );
      }
    } catch (e) {
      log('Login Login User Error: ${e.toString()}');
      emit(
        LoginError(
          'Login Failed',
          'Something went wrong, please try again',
          true,
        ),
      );
    }
  }

  void clearControllers() {
    cnicController.clear();
    passController.clear();
  }
}
