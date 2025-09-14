import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:civic_solution_mobile/data/models/api/request/check_cnic_request.dart';
import 'package:civic_solution_mobile/data/models/api/response/check_cnic_response.dart';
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
            response.message ?? 'Failed to verify cnic, please try again',
          ),
        );
      }
    } catch (e) {
      log('Login Check Cnic Error: ${e.toString()}');
      emit(LoginError('Something went wrong, please try again'));
    }
  }

  void clearControllers() {
    cnicController.clear();
    passController.clear();
  }
}
