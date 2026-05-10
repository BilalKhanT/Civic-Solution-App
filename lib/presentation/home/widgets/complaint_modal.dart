import 'dart:io';

import 'package:civic_solution_mobile/logic/complaint/add_complaint_cubit.dart';
import 'package:civic_solution_mobile/logic/complaint/add_complaint_state.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/complaint_category_grid.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/complaint_form.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/complaint_status_tile.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/visitor_card_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';
import '../../../config/utils/app_utils.dart';
import '../../widgets/cstm_flat_btn.dart';

class ComplaintModal extends StatelessWidget {
  final ColorScheme colorScheme;
  const ComplaintModal({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddComplaintCubit(),
      child: BlocConsumer<AddComplaintCubit, AddComplaintState>(
        listener: (context, state) {
          if (state is AddComplaintError) {
            AppUtils.showToast(
              context,
              colorScheme,
              state.errorTitle,
              state.errorMsg,
              true,
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<AddComplaintCubit>();
          if (state is AddComplaintInitial) {
            return Container(
              width: double.infinity,
              height: screenHeight * 0.87,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                color: colorScheme.scrim,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.03,
                  right: screenWidth * 0.03,
                  top: screenHeight * 0.01,
                  bottom: screenHeight * 0.035,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Container(
                            width: screenWidth * 0.13,
                            height: screenHeight * 0.005,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: colorScheme.primary,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.03),
                          Text(
                            'What\'s your complaint about?',
                            style: TextStyle(
                              fontFamily: 'InterSemiBold',
                              color: colorScheme.primary,
                              fontSize: screenWidth * 0.05,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.005),
                          Text(
                            'Choose a category to continue.',
                            style: TextStyle(
                              fontFamily: 'InterRegular',
                              color: colorScheme.primary,
                              fontSize: screenWidth * 0.035,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.03),
                          ComplaintCategoryGrid(
                            colorScheme: colorScheme,
                            cubit: cubit,
                          ),
                        ],
                      ),
                    ),
                    LinearProgressIndicator(
                      color: colorScheme.primary,
                      value: 0.33,
                      backgroundColor: colorScheme.scrim,
                    ),
                  ],
                ),
              ),
            );
          } else if (state is AddComplaintSuccess) {
            return Container(
              width: double.infinity,
              height: screenHeight * 0.87,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                color: colorScheme.scrim,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.03,
                  right: screenWidth * 0.03,
                  top: screenHeight * 0.01,
                  bottom: screenHeight * 0.035,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Container(
                            width: screenWidth * 0.13,
                            height: screenHeight * 0.005,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(25),
                              color: colorScheme.primary,
                            ),
                          ),
                          Expanded(
                            child: Stack(
                              children: [
                                Positioned(
                                  top: screenHeight * 0.25,
                                  left: 0,
                                  right: 0,
                                  child: Column(
                                    children: [
                                      Text(
                                        'Complaint Registered',
                                        style: TextStyle(
                                          fontFamily: 'InterSemiBold',
                                          color: colorScheme.primary,
                                          fontSize: screenWidth * 0.05,
                                        ),
                                      ),
                                      SizedBox(height: screenHeight * 0.03),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                          horizontal: screenWidth * 0.05,
                                        ),
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: colorScheme.surface,
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                        child: Column(
                                          children: <Widget>[
                                            Padding(
                                              padding: EdgeInsets.all(
                                                screenWidth * 0.02,
                                              ),
                                              child: Container(
                                                width: double.infinity,
                                                height: screenWidth * 0.25,
                                                padding: EdgeInsets.all(
                                                  screenWidth * 0.02,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: colorScheme.primary
                                                      .withValues(alpha: 0.1),
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                ),
                                                child: Image.asset(
                                                  state.complaint.image,
                                                  fit: BoxFit.fitHeight,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: screenWidth * 0.04,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  ComplaintStatusTile(
                                                    colorScheme: colorScheme,
                                                    status: 'Pending',
                                                  ),
                                                  SizedBox(
                                                    height:
                                                        screenHeight * 0.004,
                                                  ),
                                                  VisitorCardTile(
                                                    title: 'Category',
                                                    value: state
                                                        .complaint
                                                        .category,
                                                    colorScheme: colorScheme,
                                                  ),
                                                  SizedBox(
                                                    height:
                                                        screenHeight * 0.004,
                                                  ),
                                                  VisitorCardTile(
                                                    title: 'Date',
                                                    value: state.complaint.date,
                                                    colorScheme: colorScheme,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: screenHeight * 0.02,
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: <Widget>[
                                                ...List.generate(3, (index) {
                                                  final hasImage =
                                                      index <
                                                      state
                                                          .complaint
                                                          .totalImages
                                                          .length;
                                                  final image = hasImage
                                                      ? state
                                                            .complaint
                                                            .totalImages[index]
                                                      : null;

                                                  return Padding(
                                                    padding: EdgeInsets.only(
                                                      left: index == 0
                                                          ? 0
                                                          : screenWidth * 0.04,
                                                    ),
                                                    child: Container(
                                                      width: screenWidth * 0.2,
                                                      height: screenWidth * 0.2,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                        color:
                                                            colorScheme.scrim,
                                                      ),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                        child:
                                                            hasImage &&
                                                                image != null
                                                            ? Image.file(
                                                                File(
                                                                  image.path,
                                                                ),
                                                                fit: BoxFit
                                                                    .cover,
                                                              )
                                                            : null,
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              ],
                                            ),
                                            SizedBox(
                                              height: screenHeight * 0.03,
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: screenWidth * 0.04,
                                              ),
                                              child: CustomFlatButton(
                                                btnColor: colorScheme.primary,
                                                textColor: colorScheme.scrim,
                                                onPress: () async {
                                                  context.pop();
                                                },
                                                text: 'Close',
                                                isLoading: false,
                                                isDisabled: false,
                                              ),
                                            ),
                                            SizedBox(
                                              height: screenHeight * 0.03,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: screenHeight * 0.01,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: Lottie.asset(
                                      'assets/animations/success-animation.json',
                                      repeat: false,
                                      height: screenWidth * 0.7,
                                      width: screenWidth * 0.7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    LinearProgressIndicator(
                      color: colorScheme.primary,
                      value: 1,
                      backgroundColor: colorScheme.scrim,
                    ),
                  ],
                ),
              ),
            );
          } else {
            bool isLoading = false;
            if (state is AddComplaintLoading) {
              isLoading = true;
            }
            return Container(
              width: double.infinity,
              height: screenHeight * 0.87,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                color: colorScheme.scrim,
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.04,
                  right: screenWidth * 0.04,
                  top: screenHeight * 0.01,
                  bottom: screenHeight * 0.035,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Container(
                              width: screenWidth * 0.13,
                              height: screenHeight * 0.005,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(25),
                                color: colorScheme.primary,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.03),
                            Text(
                              'Make a Complaint',
                              style: TextStyle(
                                fontFamily: 'InterSemiBold',
                                color: colorScheme.primary,
                                fontSize: screenWidth * 0.05,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.008),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.1,
                              ),
                              child: Text(
                                'Please provide details about the issue. We will address it as soon as possible.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'InterRegular',
                                  color: colorScheme.primary,
                                  fontSize: screenWidth * 0.035,
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.03),
                            ComplaintForm(
                              colorScheme: colorScheme,
                              cubit: cubit,
                              isLoading: isLoading,
                            ),
                          ],
                        ),
                      ),
                    ),
                    LinearProgressIndicator(
                      color: colorScheme.primary,
                      value: 0.66,
                      backgroundColor: colorScheme.scrim,
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
