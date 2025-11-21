import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';
import '../../config/utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final ColorScheme colorScheme;
  final bool isDense;
  final bool isSearch;
  final bool isNumber;
  final bool isInside;
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final FocusNode focusNode;
  final TextInputType? textInputType;
  final FormFieldValidator<String> validatorFunction;
  final Function(String)? onChanged;
  final bool editable;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.isDense = false,
    this.isSearch = false,
    this.isInside = false,
    this.isNumber = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.textInputType,
    required this.focusNode,
    required this.obscureText,
    required this.controller,
    required this.editable,
    required this.validatorFunction,
    this.onChanged,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isDense ? screenHeight * 0.05 : screenHeight * 0.055,
      decoration: BoxDecoration(
        color: isDense ? colorScheme.primaryContainer : colorScheme.surface,
        borderRadius: isSearch
            ? BorderRadius.circular(25.0)
            : BorderRadius.circular(10.0),
        border: !isInside
            ? Border.all(color: colorScheme.shadow, width: 2)
            : null,
      ),
      child: ClipRRect(
        borderRadius: isSearch
            ? BorderRadius.circular(25.0)
            : BorderRadius.circular(10.0),
        child: TextFormField(
          keyboardType: isNumber ? TextInputType.phone : TextInputType.text,
          onChanged: onChanged,
          obscureText: obscureText,
          readOnly: !editable,
          controller: controller,
          validator: validatorFunction,
          focusNode: focusNode,
          cursorColor: AppColors.appColor,
          textAlignVertical: TextAlignVertical.center,
          style: TextStyle(
            fontFamily: 'PoppinsRegular',
            color: colorScheme.primary,
            fontSize: screenWidth * 0.035,
          ),
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            fillColor: isDense
                ? colorScheme.primaryContainer
                : colorScheme.surface,
            filled: true,
            hintStyle: TextStyle(
              fontFamily: 'PoppinsRegular',
              fontWeight: FontWeight.w400,
              color: colorScheme.secondary,
              fontSize: screenWidth * 0.03,
            ),
            hintText: hintText,
            border: InputBorder.none,
            contentPadding: EdgeInsets.only(left: screenWidth * 0.05),
            alignLabelWithHint: true,
          ),
        ),
      ),
    );
  }
}
