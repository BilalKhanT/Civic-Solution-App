import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';

class CustomDropdownField<T> extends StatelessWidget {
  final ColorScheme colorScheme;
  final bool isInside;
  final String hintText;
  final Widget? prefixIcon;
  final T? value;
  final List<T> items;
  final void Function(T?)? onChanged;
  final String Function(T) itemLabelBuilder;
  final FormFieldValidator<T>? validator;

  const CustomDropdownField({
    super.key,
    required this.colorScheme,
    required this.hintText,
    required this.items,
    required this.onChanged,
    required this.itemLabelBuilder,
    this.isInside = false,
    this.prefixIcon,
    this.value,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: screenHeight * 0.05,
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(10.0),
        border: !isInside
            ? Border.all(color: colorScheme.shadow, width: 2)
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.0),
        child: DropdownButtonFormField<T>(
          initialValue: value,
          validator: validator,
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: prefixIcon,
            fillColor: isInside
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
            contentPadding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05,
              vertical: screenHeight * 0.01,
            ),
            alignLabelWithHint: true,
          ),
          style: TextStyle(
            fontFamily: 'PoppinsRegular',
            color: colorScheme.primary,
            fontSize: screenWidth * 0.035,
          ),
          icon: const Icon(Icons.keyboard_arrow_down),
          isExpanded: true,
          borderRadius: BorderRadius.circular(10.0),
          dropdownColor: colorScheme.primaryContainer,
          elevation: 5,
          items: items.map((T item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(
                itemLabelBuilder(item),
                style: TextStyle(
                  fontFamily: 'PoppinsRegular',
                  color: colorScheme.primary,
                  fontSize: screenWidth * 0.03,
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
