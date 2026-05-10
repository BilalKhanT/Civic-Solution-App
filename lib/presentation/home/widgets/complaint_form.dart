import 'package:civic_solution_mobile/presentation/home/widgets/vehicle_chip.dart';
import 'package:civic_solution_mobile/presentation/widgets/cstm_text_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../config/global/app_global.dart';
import '../../../logic/complaint/add_complaint_cubit.dart';
import '../../widgets/cstm_attachments.dart';
import '../../widgets/cstm_flat_btn.dart';
import '../../widgets/cstm_text_field.dart';
import '../../widgets/cstm_text_label.dart';

class ComplaintForm extends StatelessWidget {
  final ColorScheme colorScheme;
  final AddComplaintCubit cubit;
  final bool isLoading;
  const ComplaintForm({
    super.key,
    required this.colorScheme,
    required this.cubit,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Column(
        children: <Widget>[
          CustomTextLabel(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'What\'s the subject?',
          ),
          SizedBox(height: screenHeight * 0.01),
          CustomTextField(
            isDense: true,
            hintText: 'E.g., Water Leakage, Noise Complaint',
            focusNode: cubit.complaintSubjectFocusNode,
            obscureText: false,
            controller: cubit.complaintSubjectController,
            editable: cubit.complaintSubjectController.text == ""
                ? true
                : false,
            prefixIcon: Padding(
              padding: EdgeInsets.all(screenWidth * 0.025),
              child: SvgPicture.asset('assets/svgs/person.svg'),
            ),
            validatorFunction: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Subject is required';
              }
              if (value.trim().length < 4) {
                return 'Subject must be at least 4 characters';
              }
              return null;
            },
            colorScheme: colorScheme,
          ),
          SizedBox(height: screenHeight * 0.03),
          CustomTextLabel(
            colorScheme: colorScheme,
            textAlignment: Alignment.centerLeft,
            labelText: 'Write a short description',
          ),
          SizedBox(height: screenHeight * 0.01),
          CustomTextBox(
            isDense: true,
            hintText: 'Please describe the issue in detail...',
            focusNode: cubit.complaintDescriptionFocusNode,
            controller: cubit.complaintDescriptionController,
            editable: !isLoading,
            validatorFunction: (_) {},
            colorScheme: colorScheme,
          ),
          SizedBox(height: screenHeight * 0.03),
          CustomAttachments(
            colorScheme: colorScheme,
            cubit: cubit,
            maxAttachments: 3,
          ),
          SizedBox(height: screenHeight * 0.05),
          CustomFlatButton(
            btnColor: colorScheme.primary,
            textColor: colorScheme.scrim,
            onPress: () {
              if (formKey.currentState?.validate() ?? false) {
                cubit.addComplaint();
              }
            },
            text: 'Submit Complaint',
            isLoading: isLoading,
            isDisabled: false,
          ),
        ],
      ),
    );
  }
}
