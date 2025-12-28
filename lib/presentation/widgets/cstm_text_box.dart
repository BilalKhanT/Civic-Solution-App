import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';
import '../../config/utils/app_colors.dart';

class CustomTextBox extends StatelessWidget {
  final ColorScheme colorScheme;
  final bool isDense;
  final String hintText;
  final Widget? prefixIcon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final FocusNode focusNode;
  final FormFieldValidator<String> validatorFunction;
  final Function(String)? onChanged;
  final bool editable;
  final int? maxLines;
  final int minLines;

  const CustomTextBox({
    super.key,
    required this.hintText,
    this.isDense = false,
    this.prefixIcon,
    this.validator,
    required this.focusNode,
    required this.controller,
    required this.editable,
    required this.validatorFunction,
    this.onChanged,
    required this.colorScheme,
    this.maxLines,
    this.minLines = 6,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      readOnly: !editable,
      controller: controller,
      validator: validatorFunction,
      focusNode: focusNode,
      cursorColor: AppColors.appColor,
      textAlignVertical: TextAlignVertical.top,
      maxLines: maxLines ?? minLines,
      minLines: minLines,
      style: TextStyle(
        fontFamily: 'InterRegular',
        color: colorScheme.primary,
        fontSize: screenWidth * 0.035,
      ),
      decoration: InputDecoration(
        isDense: true,
        prefixIcon: prefixIcon,
        fillColor: isDense
            ? colorScheme.primaryContainer
            : colorScheme.surface,
        filled: true,
        hintStyle: TextStyle(
          fontFamily: 'InterRegular',
          color: colorScheme.secondary,
          fontSize: screenWidth * 0.035,
        ),
        hintText: hintText,
        contentPadding: EdgeInsets.all(screenWidth * 0.05),
        alignLabelWithHint: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: colorScheme.shadow, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: colorScheme.shadow, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: colorScheme.shadow, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 1),
        ),
      ),
    );
  }
}

