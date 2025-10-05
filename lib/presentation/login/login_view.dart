import 'package:civic_solution_mobile/logic/login/login_cubit.dart';
import 'package:civic_solution_mobile/presentation/login/widgets/app_card.dart';
import 'package:civic_solution_mobile/presentation/login/widgets/login_form.dart';
import 'package:civic_solution_mobile/presentation/login/widgets/welcome_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../config/global/app_global.dart';
import '../../config/route/route_names.dart';
import '../../config/utils/app_utils.dart';
import '../../logic/login/login_state.dart';
import '../../logic/login/toggle_pass_cubit.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is FirstLogin) {
            AppUtils.showToast(
              context,
              colorScheme,
              state.title,
              state.msg,
              false,
            );
            context.push(RouteNames.signupRoute, extra: state.cnic);
          } else if (state is LoginSuccess) {
            context.read<LoginCubit>().emitInitial();
            AppUtils.showToast(
              context,
              colorScheme,
              state.title,
              state.msg,
              false,
            );
            // context.go(RouteNames.homeRoute);
          } else if (state is LoginError) {
            AppUtils.showToast(
              context,
              colorScheme,
              state.errorTitle,
              state.errorMsg,
              true,
            );
          } else if (state is ForgotPassword) {
            AppUtils.showToast(
              context,
              colorScheme,
              state.alertTitle,
              state.alertMsg,
              false,
            );
            context.push(RouteNames.forgotPasswordRoute, extra: state.data);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: SafeArea(
              child: Column(
                children: <Widget>[
                  AppCard(appLogo: 'appLogo'),
                  SizedBox(height: screenHeight * 0.025),
                  WelcomeText(colorScheme: colorScheme),
                  SizedBox(height: screenHeight * 0.035),
                  BlocProvider(
                    create: (context) => PassToggleCubit(),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.04,
                      ),
                      child: LoginForm(colorScheme: colorScheme),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
