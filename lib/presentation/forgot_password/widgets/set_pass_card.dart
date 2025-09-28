import 'package:civic_solution_mobile/logic/forgot_password/forgot_pass_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/login/toggle_pass_cubit.dart';
import '../../../logic/login/toggle_pass_state.dart';
import '../../widgets/cstm_set_password.dart';
import '../../widgets/cstm_text_field.dart';

class SetPassCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final ForgotPasswordCubit cubit;
  const SetPassCard({
    super.key,
    required this.colorScheme,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PassToggleCubit(),
      child: CustomSetPassword(
        colorScheme: colorScheme,
        passwordField: BlocBuilder<PassToggleCubit, PassToggleState>(
          builder: (context, state) {
            return CustomTextField(
              isInside: true,
              colorScheme: colorScheme,
              prefixIcon: Icon(Icons.lock_outline, color: colorScheme.tertiary),
              suffixIcon: IconButton(
                onPressed: () =>
                    context.read<PassToggleCubit>().togglePasswordVisibility(),
                icon: context.read<PassToggleCubit>().passwordToggle
                    ? Icon(Icons.visibility_off, color: colorScheme.tertiary)
                    : Icon(Icons.visibility, color: colorScheme.tertiary),
              ),
              hintText: 'Enter password',
              focusNode: cubit.passNode,
              obscureText: context.read<PassToggleCubit>().passwordToggle,
              controller: cubit.passController,
              editable: true,
              validatorFunction: (value) {},
            );
          },
        ),
        confirmPasswordField: BlocBuilder<PassToggleCubit, PassToggleState>(
          builder: (context, state) {
            return CustomTextField(
              isInside: true,
              colorScheme: colorScheme,
              prefixIcon: Icon(Icons.lock_outline, color: colorScheme.tertiary),
              suffixIcon: IconButton(
                onPressed: () => context
                    .read<PassToggleCubit>()
                    .toggleConfirmPasswordVisibility(),
                icon: context.read<PassToggleCubit>().confirmPasswordToggle
                    ? Icon(Icons.visibility_off, color: colorScheme.tertiary)
                    : Icon(Icons.visibility, color: colorScheme.tertiary),
              ),
              hintText: 'Confirm password',
              focusNode: cubit.confirmPassNode,
              obscureText: context
                  .read<PassToggleCubit>()
                  .confirmPasswordToggle,
              controller: cubit.confirmPassController,
              editable: true,
              validatorFunction: (value) {},
            );
          },
        ),
      ),
    );
  }
}
