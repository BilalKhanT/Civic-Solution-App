import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';
import 'cstm_text_heading.dart';
import 'cstm_text_sub_heading.dart';

class CustomSetPassword extends StatelessWidget {
  final ColorScheme colorScheme;
  final BlocBuilder passwordField;
  final BlocBuilder confirmPasswordField;
  const CustomSetPassword({
    super.key,
    required this.colorScheme,
    required this.passwordField,
    required this.confirmPasswordField,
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
            labelText: 'Create New Password',
          ),
          SizedBox(height: screenHeight * 0.005),
          CustomTextSubHeading(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText:
                'Please enter a password and ensure it is unique',
          ),
          SizedBox(height: screenHeight * 0.03),
          passwordField,
          SizedBox(height: screenHeight * 0.02),
          confirmPasswordField,
        ],
      ),
    );
  }
}
