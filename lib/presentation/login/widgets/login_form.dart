import 'package:civic_solution_mobile/logic/login/toggle_pass_state.dart';
import 'package:civic_solution_mobile/presentation/widgets/cstm_text_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';
import '../../../logic/login/login_cubit.dart';
import '../../../logic/login/login_state.dart';
import '../../../logic/login/toggle_pass_cubit.dart';
import '../../widgets/cstm_flat_btn.dart';
import '../../widgets/cstm_text_btn.dart';
import '../../widgets/cstm_text_field.dart';

class LoginForm extends StatelessWidget {
  final ColorScheme colorScheme;
  const LoginForm({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final loginCubit = context.read<LoginCubit>();
    bool isLogin = false;
    return Form(
      key: formKey,
      child: Column(
        children: <Widget>[
          CustomTextLabel(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'Cnic Number',
          ),
          SizedBox(height: screenHeight * 0.01),
          CustomTextField(
            isNumber: true,
            colorScheme: colorScheme,
            prefixIcon: Icon(Icons.credit_card, color: colorScheme.tertiary),
            hintText: 'Enter phone number',
            focusNode: loginCubit.cnicFocusNode,
            obscureText: false,
            controller: loginCubit.cnicController,
            editable: true,
            validatorFunction: (value) {},
          ),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              if (state is LoginPassword ||
                  (state is LoginLoading && state.showPass) ||
                  (state is LoginError && state.showPass)) {
                isLogin = true;
                return Column(
                  children: <Widget>[
                    SizedBox(height: screenHeight * 0.015),
                    CustomTextLabel(
                      colorScheme: colorScheme,
                      textAlignment: Alignment.centerLeft,
                      labelText: 'Password',
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    BlocBuilder<PassToggleCubit, PassToggleState>(
                      builder: (context, state) {
                        return CustomTextField(
                          colorScheme: colorScheme,
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            color: colorScheme.tertiary,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () => context
                                .read<PassToggleCubit>()
                                .togglePasswordVisibility(),
                            icon: context
                                .read<PassToggleCubit>().passwordToggle
                                ? Icon(
                                    Icons.visibility_off,
                                    color: colorScheme.tertiary,
                                  )
                                : Icon(
                                    Icons.visibility,
                                    color: colorScheme.tertiary,
                                  ),
                          ),
                          hintText: 'Enter password',
                          focusNode: loginCubit.passFocusNode,
                          obscureText: context
                              .read<PassToggleCubit>().passwordToggle,
                          controller: loginCubit.passController,
                          editable: true,
                          validatorFunction: (value) {},
                        );
                      },
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    CustomTextButton(
                      text: 'Forgot Password?',
                      onPress: () => loginCubit.sendOtp(),
                      textColor: colorScheme.secondary,
                      btnAlignment: Alignment.centerRight,
                    ),
                  ],
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
          SizedBox(height: screenHeight * 0.035),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              bool isLoading = false;
              if (state is LoginLoading) {
                isLoading = true;
              }
              return CustomFlatButton(
                isDisabled: false,
                btnColor: AppColors.appColor,
                textColor: Colors.white,
                onPress: () async {
                  if (formKey.currentState != null) {
                    if (formKey.currentState!.validate()) {
                      if (isLogin) {
                        loginCubit.login();
                      } else {
                        loginCubit.checkCnic();
                      }
                    }
                  }
                },
                text: isLogin ? 'Login' : 'Continue',
                isLoading: isLoading,
              );
            },
          ),
        ],
      ),
    );
  }
}
