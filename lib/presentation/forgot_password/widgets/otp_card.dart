import 'package:civic_solution_mobile/logic/forgot_password/forgot_pass_cubit.dart';
import 'package:civic_solution_mobile/presentation/widgets/cstm_text_btn.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../../config/global/app_global.dart';
import '../../widgets/cstm_text_heading.dart';
import '../../widgets/cstm_text_sub_heading.dart';

class OtpCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final ForgotPasswordCubit cubit;
  final String contact;
  final String cnic;
  final String reqId;
  const OtpCard({
    super.key,
    required this.colorScheme,
    required this.cubit,
    required this.contact,
    required this.cnic,
    required this.reqId,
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
            labelText: 'Enter OTP',
          ),
          SizedBox(height: screenHeight * 0.005),
          CustomTextSubHeading(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'Please enter the otp send to your $contact',
          ),
          SizedBox(height: screenHeight * 0.03),
          Pinput(
            length: 5,
            pinAnimationType: PinAnimationType.fade,
            mainAxisAlignment: MainAxisAlignment.center,
            animationCurve: Curves.easeIn,
            separatorBuilder: (index) => SizedBox(width: screenWidth * 0.03),
            keyboardType: TextInputType.number,
            onCompleted: (value) {
              cubit.verifyOtp(cnic, reqId, value);
            },
          ),
          SizedBox(height: screenHeight * 0.015),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
            child: CustomTextButton(
              text: 'Resend Code',
              onPress: () {
                if (cubit.buttonDisabled) {
                  cubit.resendOtp(cnic);
                }
              },
              textColor: colorScheme.secondary,
              btnAlignment: Alignment.centerRight,
            ),
          ),
        ],
      ),
    );
  }
}
