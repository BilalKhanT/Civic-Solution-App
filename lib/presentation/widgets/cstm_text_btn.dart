import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';

class CustomTextButton extends StatelessWidget {
  final String text;
  final Function() onPress;
  final Color textColor;
  final Alignment btnAlignment;
  const CustomTextButton({
    super.key,
    required this.text,
    required this.onPress,
    required this.textColor,
    required this.btnAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: btnAlignment,
      child: InkWell(
        onTap: onPress,
        child: Text(
          text,
          textAlign: TextAlign.left,
          style: TextStyle(
            fontFamily: 'PoppinsMedium',
            fontSize: screenWidth * 0.03,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
