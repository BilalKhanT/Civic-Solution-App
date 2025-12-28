import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/utils/app_utils.dart';
import 'package:civic_solution_mobile/logic/home/add_visitor_cubit.dart';
import 'package:civic_solution_mobile/logic/home/add_visitor_state.dart';
import 'package:civic_solution_mobile/logic/home/home_cubit.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/category_grid.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/visitor_card_tile.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/visitor_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../widgets/cstm_flat_btn.dart';

class VisitorModal extends StatelessWidget {
  final ColorScheme colorScheme;
  const VisitorModal({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddVisitorCubit(),
      child: BlocConsumer<AddVisitorCubit, AddVisitorState>(
        listener: (context, state) {
          if (state is AddVisitorSuccess) {
            context.read<HomeCubit>().appendVisitorList(state.visitor);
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
        builder: (context, state) {
          final cubit = context.read<AddVisitorCubit>();
          if (state is AddVisitorInitial) {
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
                            'Who’s visiting you?',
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
                          CategoryGrid(colorScheme: colorScheme, cubit: cubit),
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
          } else if (state is AddVisitorSuccess) {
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
                                  child:  Column(
                                    children: [
                                      Text(
                                        'Visitor Pass Generated',
                                        style: TextStyle(
                                          fontFamily: 'InterSemiBold',
                                          color: colorScheme.primary,
                                          fontSize: screenWidth * 0.05,
                                        ),
                                      ),
                                      SizedBox(height: screenHeight * 0.03,),
                                      Container(
                                        margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            color: colorScheme.surface,
                                            borderRadius: BorderRadius.circular(14)
                                        ),
                                        child: Column(
                                          children: <Widget>[
                                            Padding(
                                              padding: EdgeInsets.all(screenWidth * 0.02,),
                                              child: Container(
                                                width: double.infinity,
                                                height: screenWidth * 0.25,
                                                padding: EdgeInsets.all(screenWidth * 0.02),
                                                decoration: BoxDecoration(
                                                  color: colorScheme.primary.withValues(alpha: 0.1),
                                                  borderRadius: BorderRadius.circular(14),
                                                ),
                                                child: Image.asset(
                                                  state.visitor.image,
                                                  fit: BoxFit.fitHeight,
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  VisitorCardTile(title: 'Visitor Pass Code', value: state.visitor.entryCode, colorScheme: colorScheme),
                                                  SizedBox(height: screenHeight * 0.004,),
                                                  VisitorCardTile(title: 'Visitor Name', value: state.visitor.visitorName, colorScheme: colorScheme),
                                                  SizedBox(height: screenHeight * 0.004,),
                                                  VisitorCardTile(title: 'Visitor Category', value: state.visitor.visitorType, colorScheme: colorScheme),
                                                  SizedBox(height: screenHeight * 0.004,),
                                                  VisitorCardTile(title: 'License Number', value: state.visitor.licensePlate, colorScheme: colorScheme),
                                                  SizedBox(height: screenHeight * 0.004,),
                                                  VisitorCardTile(title: 'Date', value: state.visitor.date, colorScheme: colorScheme),
                                                ],
                                              ),
                                            ),
                                            SizedBox(height: screenHeight * 0.03,),
                                            Padding(
                                              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                                              child: CustomFlatButton(
                                                btnColor: colorScheme.primary,
                                                textColor: colorScheme.scrim,
                                                onPress: () async {
                                                  context.pop();
                                                  await context.read<HomeCubit>().shareVisitorAccess(state.visitor.entryCode, state.visitor.visitorName);
                                                },
                                                text: 'Share Visitor Pass',
                                                isLoading: false,
                                                isDisabled: false,
                                              ),
                                            ),
                                            SizedBox(height: screenHeight * 0.03,),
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
            if (state is AddVisitorLoading) {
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
                              'Let\'s create your visitor pass!',
                              style: TextStyle(
                                fontFamily: 'InterSemiBold',
                                color: colorScheme.primary,
                                fontSize: screenWidth * 0.05,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.008),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.15,
                              ),
                              child: Text(
                                'Add a few details and we\'ll generate the pass instantly.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'InterRegular',
                                  color: colorScheme.primary,
                                  fontSize: screenWidth * 0.035,
                                ),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.03),
                            VisitorForm(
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
