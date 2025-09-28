import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/utils/app_colors.dart';
import 'package:civic_solution_mobile/data/models/ui/forgot_pass_data.dart';
import 'package:civic_solution_mobile/logic/forgot_password/forgot_pass_cubit.dart';
import 'package:civic_solution_mobile/logic/forgot_password/forgot_pass_state.dart';
import 'package:civic_solution_mobile/logic/login/login_cubit.dart';
import 'package:civic_solution_mobile/presentation/forgot_password/widgets/otp_card.dart';
import 'package:civic_solution_mobile/presentation/forgot_password/widgets/set_pass_card.dart';
import 'package:civic_solution_mobile/presentation/widgets/cstm_screen_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../config/utils/app_utils.dart';
import '../widgets/cstm_flat_btn.dart';

class ForgotPassView extends StatelessWidget {
  final ForgotPasswordData data;
  const ForgotPassView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final colorScheme = Theme.of(context).colorScheme;
    bool isLoading = false;
    String reqId = data.reqId;
    return BlocProvider(
      create: (context) => ForgotPasswordCubit(),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, dynamic result) async {
          if (!didPop) {
            context.read<LoginCubit>().emitPasswordState();
            context.pop();
          }
        },
        child: Scaffold(
          backgroundColor: colorScheme.surface,
          appBar: AppBar(
            title: CustomScreenTitle(
              colorScheme: colorScheme,
              labelText: 'Forgot Password',
            ),
            centerTitle: true,
            leading: IconButton(
              onPressed: () {
                context.read<LoginCubit>().emitPasswordState();
                context.pop();
              },
              icon: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.appColor,
                size: screenWidth * 0.052,
              ),
            ),
          ),
          body: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
            listener: (context, state) {
              if (state is ForgotPasswordSuccess) {
                isLoading = false;
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.title,
                  state.msg,
                  false,
                );
                if (state.canPop) {
                  context.read<LoginCubit>().emitPasswordState();
                  context.pop();
                }
              }
              else if (state is ForgotPasswordError) {
                isLoading = false;
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.errorTitle,
                  state.errorMsg,
                  true,
                );
              }
              else if (state is ForgotPasswordLoading) {
                isLoading = true;
              }
              else if (state is ForgotPasswordOtpResend) {
                isLoading = false;
                AppUtils.showToast(
                  context,
                  colorScheme,
                  state.title,
                  state.msg,
                  false,
                );
                reqId = state.reqId;
              }
            },
            builder: (context, state) {
              final cubit = context.read<ForgotPasswordCubit>();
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
                          OtpCard(
                            colorScheme: colorScheme,
                            cubit: cubit,
                            contact: data.contact,
                            cnic: data.cnicNumber,
                            reqId: reqId,
                          ),
                          SizedBox(height: screenHeight * 0.03),
                          SetPassCard(colorScheme: colorScheme, cubit: cubit),
                          SizedBox(height: screenHeight * 0.04),
                          CustomFlatButton(
                            isDisabled: cubit.buttonDisabled,
                            btnColor: AppColors.appColor,
                            textColor: Colors.white,
                            onPress: () {
                              if (formKey.currentState != null) {
                                if (formKey.currentState!.validate()) {
                                  cubit.resetPassword(data.cnicNumber, reqId);
                                }
                              }
                            },
                            text: 'Reset Password',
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
      ),
    );
  }
}
