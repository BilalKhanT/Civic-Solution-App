import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/utils/app_colors.dart';
import 'package:civic_solution_mobile/logic/visitor/add_visitor_cubit.dart';
import 'package:civic_solution_mobile/logic/visitor/add_visitor_state.dart';
import 'package:civic_solution_mobile/presentation/widgets/cstm_flat_btn.dart';
import 'package:civic_solution_mobile/presentation/widgets/cstm_text_heading.dart';
import 'package:civic_solution_mobile/presentation/widgets/cstm_text_label.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../config/utils/app_utils.dart';
import '../../widgets/cstm_drop_down_field.dart';
import '../../widgets/cstm_text_field.dart';

class AddVisitorModal extends StatefulWidget {
  final ColorScheme colorScheme;
  const AddVisitorModal({super.key, required this.colorScheme});

  @override
  State<AddVisitorModal> createState() => _AddVisitorModalState();
}

class _AddVisitorModalState extends State<AddVisitorModal> {
  late final AddVisitorCubit cubit;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    cubit = context.read<AddVisitorCubit>();
  }

  @override
  Widget build(BuildContext context) {
    bool isLoading = false;
    final colorScheme = widget.colorScheme;
    return BlocListener<AddVisitorCubit, AddVisitorState>(
      listener: (context, state) {
        if (state is AddVisitorSuccess) {
          cubit.clearController();
          AppUtils.showToast(
            context,
            colorScheme,
            state.title,
            state.msg,
            false,
          );
          context.pop();
        } else if (state is AddVisitorError) {
          AppUtils.showToast(
            context,
            colorScheme,
            state.errorTitle,
            state.errorMsg,
            true,
          );
        }
      },
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (bool didPop, dynamic result) async {
          if (!didPop) {
            cubit.clearController();
            context.pop();
          }
        },
        child: SafeArea(
          top: false,
          child: AnimatedPadding(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SingleChildScrollView(
              child: Container(
                width: screenWidth,
                constraints: BoxConstraints(maxHeight: screenHeight * 0.9),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15.0),
                    topRight: Radius.circular(15.0),
                  ),
                ),
                child: Form(
                  key: formKey,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: screenHeight * 0.02,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            CustomTextHeading(
                              colorScheme: colorScheme,
                              textAlignment: Alignment.centerLeft,
                              labelText: 'Visitor Details',
                            ),
                            InkWell(
                              onTap: () {
                                cubit.clearController();
                                context.pop();
                              },
                              child: SvgPicture.asset(
                                'assets/svgs/cancel.svg',
                                // ignore: deprecated_member_use
                                color: colorScheme.primary,
                                height: screenHeight * 0.04,
                                width: screenHeight * 0.04,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        CustomTextLabel(
                          colorScheme: colorScheme,
                          textAlignment: Alignment.centerLeft,
                          labelText: 'Visitor Type',
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        BlocBuilder<AddVisitorCubit, AddVisitorState>(
                          builder: (context, state) {
                            return CustomDropdownField<String>(
                              colorScheme: colorScheme,
                              hintText: 'Select',
                              value: cubit.selectedVisitorType,
                              items: cubit.visitorTypeList,
                              itemLabelBuilder: (String item) => item,
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  cubit.changeVisitorType(newValue);
                                }
                              },
                              prefixIcon: Icon(
                                Icons.car_crash_outlined,
                                color: Colors.grey.shade700,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        CustomTextLabel(
                          colorScheme: colorScheme,
                          textAlignment: Alignment.centerLeft,
                          labelText: 'Visitor Name',
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        CustomTextField(
                          colorScheme: colorScheme,
                          prefixIcon: Icon(
                            Icons.person_2_outlined,
                            color: colorScheme.tertiary,
                          ),
                          hintText: 'Enter visitor name',
                          focusNode: cubit.visitorNameFocusNode,
                          obscureText: false,
                          controller: cubit.visitorNameController,
                          editable: true,
                          validatorFunction: (value) {},
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        CustomTextLabel(
                          colorScheme: colorScheme,
                          textAlignment: Alignment.centerLeft,
                          labelText: 'Vehicle Type',
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        BlocBuilder<AddVisitorCubit, AddVisitorState>(
                          builder: (context, state) {
                            return CustomDropdownField<String>(
                              colorScheme: colorScheme,
                              hintText: 'Select',
                              value: cubit.selectedVehicleType,
                              items: cubit.vehicleTypeList,
                              itemLabelBuilder: (String item) => item,
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  cubit.changeVehicleType(newValue);
                                }
                              },
                              prefixIcon: Icon(
                                Icons.car_crash_outlined,
                                color: Colors.grey.shade700,
                              ),
                            );
                          },
                        ),
                        SizedBox(height: screenHeight * 0.02),
                        CustomTextLabel(
                          colorScheme: colorScheme,
                          textAlignment: Alignment.centerLeft,
                          labelText: 'License Plate',
                        ),
                        SizedBox(height: screenHeight * 0.01),
                        CustomTextField(
                          colorScheme: colorScheme,
                          prefixIcon: Icon(
                            Icons.credit_card,
                            color: colorScheme.tertiary,
                          ),
                          hintText: 'Enter license plate number',
                          focusNode: cubit.licensePlateFocusNode,
                          obscureText: false,
                          controller: cubit.licensePlateController,
                          editable: true,
                          validatorFunction: (value) {},
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        BlocBuilder<AddVisitorCubit, AddVisitorState>(
                          builder: (context, state) {
                            if (state is AddVisitorLoading) {
                              isLoading = true;
                            } else {
                              isLoading = false;
                            }
                            return CustomFlatButton(
                              btnColor: AppColors.appColor,
                              textColor: Colors.white,
                              onPress: () => cubit.addVisitor(),
                              text: 'Submit',
                              isLoading: isLoading,
                              isDisabled: false,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
