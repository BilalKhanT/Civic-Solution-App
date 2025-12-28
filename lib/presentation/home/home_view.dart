import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/utils/app_colors.dart';
import 'package:civic_solution_mobile/logic/home/home_cubit.dart';
import 'package:civic_solution_mobile/logic/home/home_state.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/complaint_modal.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/home_top_bar.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/service_card.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/visitor_card.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/visitor_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    context.read<HomeCubit>().loadHomeData();
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is HomeLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is HomeLoaded) {
              return RefreshIndicator(
                onRefresh: () => context.read<HomeCubit>().loadHomeData(),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: screenWidth * 0.04,
                      top: screenHeight * 0.02,
                      right: screenWidth * 0.04,
                      bottom: screenHeight * 0.12,
                    ),
                    child: Column(
                      children: <Widget>[
                        HomeTopBar(colorScheme: colorScheme, data: state.home),
                        SizedBox(height: screenHeight * 0.04),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            ServiceCard(
                              colorScheme: colorScheme,
                              bgColor: colorScheme.secondaryContainer,
                              imagePath: 'assets/images/visitor-pass.png',
                              text: 'Create\nVisitor Pass',
                              isAvailable: true,
                              onPress: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  enableDrag: true,
                                  isDismissible: false,
                                  useRootNavigator: true,
                                  useSafeArea: true,
                                  builder: (BuildContext bc) {
                                    return VisitorModal(colorScheme: colorScheme);
                                  },
                                );
                              },
                            ),
                            ServiceCard(
                              colorScheme: colorScheme,
                              bgColor: colorScheme.secondaryContainer,
                              imagePath: 'assets/images/complaint.png',
                              text: 'Make a\nComplaint',
                              isAvailable: true,
                              onPress: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  enableDrag: true,
                                  isDismissible: false,
                                  useRootNavigator: true,
                                  useSafeArea: true,
                                  builder: (BuildContext bc) {
                                    return ComplaintModal(colorScheme: colorScheme);
                                  },
                                );
                              },
                            ),
                            ServiceCard(
                              colorScheme: colorScheme,
                              bgColor: colorScheme.secondaryContainer,
                              imagePath: 'assets/images/mailbox.png',
                              text: 'Check\nMailbox',
                              isAvailable: false,
                              onPress: () {},
                            ),
                            ServiceCard(
                              colorScheme: colorScheme,
                              bgColor: colorScheme.secondaryContainer,
                              imagePath: 'assets/images/bills.png',
                              text: 'Pay\nUtility Bills',
                              isAvailable: false,
                              onPress: () {},
                            ),
                          ],
                        ),
                        SizedBox(height: screenHeight * 0.04),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Upcoming Visits',
                              style: TextStyle(
                                fontFamily: 'InterSemiBold',
                                color: colorScheme.primary,
                                fontSize: screenWidth * 0.055,
                              ),
                            ),
                            SizedBox(width: screenWidth * 0.02),
                            Container(
                              height: screenWidth * 0.01,
                              width: screenWidth * 0.01,
                              decoration: BoxDecoration(
                                color: colorScheme.primary,
                                borderRadius: BorderRadius.circular(100),
                              ),
                            ),
                            SizedBox(width: screenWidth * 0.02),
                            Text(
                              state.home.currentDate,
                              style: TextStyle(
                                fontFamily: 'InterRegular',
                                color: colorScheme.primary,
                                fontSize: screenWidth * 0.035,
                              ),
                            ),
                          ],
                        ),
                        state.visitors.isEmpty
                            ? Column(
                                children: <Widget>[
                                  SizedBox(height: screenHeight * 0.07),
                                  Image.asset(
                                    'assets/images/empty.png',
                                    width: screenWidth * 0.3,
                                  ),
                                  SizedBox(height: screenHeight * 0.03),
                                  Text(
                                    'Quiet for now ✨',
                                    style: TextStyle(
                                      fontFamily: 'InterSemiBold',
                                      color: colorScheme.primary,
                                      fontSize: screenWidth * 0.035,
                                    ),
                                  ),
                                  SizedBox(height: screenHeight * 0.005),
                                  Text(
                                    'Your upcoming visitors will appear here.',
                                    style: TextStyle(
                                      fontFamily: 'InterRegular',
                                      color: colorScheme.primary,
                                      fontSize: screenWidth * 0.035,
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                          children: <Widget>[
                            SizedBox(height: screenHeight * 0.02,),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: BouncingScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: screenWidth * 0.015,
                                mainAxisSpacing: screenHeight * 0.01,
                                childAspectRatio: 1.15,
                              ),
                              itemCount: state.visitors.length,
                              itemBuilder: (context, index) {
                                final visitor = state.visitors[index];

                                return VisitorCard(
                                  colorScheme: colorScheme,
                                  bgColor: AppColors.categoryCardColor,
                                  visitorPassId: visitor.entryCode,
                                  visitorName: visitor.visitorName,
                                  visitorType: visitor.visitorType,
                                  visitorImage: visitor.image,
                                  onPress: () async {
                                    await context.read<HomeCubit>().shareVisitorAccess(visitor.entryCode, visitor.visitorName);
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            } else if (state is HomeError) {
              return SizedBox.shrink();
            } else {
              return SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
