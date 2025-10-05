import 'package:civic_solution_mobile/logic/signup/signup_cubit.dart';
import 'package:civic_solution_mobile/logic/signup/signup_state.dart';
import 'package:civic_solution_mobile/presentation/sign_up/widgets/create_pass_card.dart';
import 'package:civic_solution_mobile/presentation/sign_up/widgets/set_profile_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../config/global/app_global.dart';
import '../../config/route/route_names.dart';
import '../../config/utils/app_colors.dart';
import '../../config/utils/app_utils.dart';
import '../widgets/cstm_flat_btn.dart';
import '../widgets/cstm_screen_title.dart';

class SignUpView extends StatelessWidget {
  final String cnic;
  const SignUpView({super.key, required this.cnic});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final formKey = GlobalKey<FormState>();
    bool isLoading = false;
    return BlocProvider(
      create: (context) => SignupCubit(),
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        appBar: AppBar(
          title: CustomScreenTitle(
            colorScheme: colorScheme,
            labelText: 'Profile Setup',
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: Icon(
              Icons.arrow_back_ios_new,
              color: AppColors.appColor,
              size: screenWidth * 0.052,
            ),
          ),
        ),
        body: BlocConsumer<SignupCubit, SignupState>(
          listener: (context, state) {
            if (state is SignupSuccess) {
              isLoading = false;
              AppUtils.showToast(
                context,
                colorScheme,
                state.title,
                state.msg,
                false,
              );
              context.go(RouteNames.homeRoute);
            } else if (state is SignupError) {
              isLoading = false;
              AppUtils.showToast(
                context,
                colorScheme,
                state.errorTitle,
                state.errorMsg,
                true,
              );
            } else if (state is SignupLoading) {
              isLoading = true;
            }
          },
          builder: (context, state) {
            final cubit = context.read<SignupCubit>();
            return SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02,
                  ),
                  child: Form(
                    key: formKey,
                    child: Column(
                      children: <Widget>[
                        SetProfileCard(colorScheme: colorScheme, cubit: cubit),
                        SizedBox(height: screenHeight * 0.02),
                        CreatePassCard(colorScheme: colorScheme, cubit: cubit),
                        SizedBox(height: screenHeight * 0.04),
                        CustomFlatButton(
                          isDisabled: false,
                          btnColor: AppColors.appColor,
                          textColor: Colors.white,
                          onPress: () {
                            if (formKey.currentState != null) {
                              if (formKey.currentState!.validate()) {
                                cubit.signUpUser(cnic);
                              }
                            }
                          },
                          text: 'Continue',
                          isLoading: isLoading,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
