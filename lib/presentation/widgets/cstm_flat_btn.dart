import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';

class CustomFlatButton extends StatelessWidget {
  final Color btnColor;
  final Color textColor;
  final String text;
  final Function() onPress;
  final bool isLoading;
  final bool isDisabled;
  const CustomFlatButton({
    super.key,
    required this.btnColor,
    required this.textColor,
    required this.onPress,
    required this.text,
    required this.isLoading,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isDisabled ? () {} : onPress,
      child: Container(
        width: screenWidth,
        decoration: BoxDecoration(
          color: !isDisabled ? btnColor : Colors.grey,
          borderRadius: BorderRadius.circular(14.0),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: screenHeight * 0.015),
            child: isLoading
                ? Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.05,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        SizedBox(
                          height: screenWidth * 0.05,
                          width: screenWidth * 0.05,
                        ),
                        FadeInUp(
                          duration: Duration(milliseconds: 500),
                          child: Text(
                            'Processing',
                            style: TextStyle(
                              fontFamily: 'InterSemiBold',
                              fontSize: screenWidth * 0.035,
                              color: textColor,
                            ),
                          ),
                        ),
                        FadeInLeft(
                          duration: Duration(milliseconds: 500),
                          child: SizedBox(
                            height: screenWidth * 0.05,
                            width: screenWidth * 0.05,
                            child: CircularProgressIndicator(
                              color: textColor,
                              strokeWidth: 2.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Text(
                    text,
                    style: TextStyle(
                      fontFamily: 'InterSemiBold',
                      fontSize: screenWidth * 0.035,
                      color: !isDisabled ? textColor : Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
