import 'package:civic_solution_mobile/logic/signup/signup_cubit.dart';
import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';
import '../../widgets/cstm_text_field.dart';
import '../../widgets/cstm_text_heading.dart';
import '../../widgets/cstm_text_sub_heading.dart';

class SetProfileCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final SignupCubit cubit;
  const SetProfileCard({
    super.key,
    required this.colorScheme,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenHeight * 0.02,
      ),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        children: <Widget>[
          CustomTextHeading(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'Setup Profile',
          ),
          SizedBox(height: screenHeight * 0.005),
          CustomTextSubHeading(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'Please set up your profile, this is a one time step',
          ),
          SizedBox(height: screenHeight * 0.03),
          CustomTextField(
            isNumber: true,
            isInside: true,
            colorScheme: colorScheme,
            prefixIcon: Icon(Icons.phone_outlined, color: colorScheme.tertiary),
            hintText: 'Enter phone number',
            focusNode: cubit.phoneNode,
            obscureText: false,
            controller: cubit.phoneController,
            editable: true,
            validatorFunction: (value) {},
          ),
          SizedBox(height: screenHeight * 0.02),
          CustomTextField(
            isInside: true,
            colorScheme: colorScheme,
            prefixIcon: Icon(Icons.email_outlined, color: colorScheme.tertiary),
            hintText: 'Enter email (optional)',
            focusNode: cubit.emailNode,
            obscureText: false,
            controller: cubit.emailController,
            editable: true,
            validatorFunction: (value) {},
          ),
        ],
      ),
    );
  }
}
