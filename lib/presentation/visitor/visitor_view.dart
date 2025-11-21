import 'package:civic_solution_mobile/logic/visitor/visitor_cubit.dart';
import 'package:civic_solution_mobile/logic/visitor/visitor_state.dart';
import 'package:civic_solution_mobile/logic/visitor/add_visitor_cubit.dart';
import 'package:civic_solution_mobile/presentation/visitor/widgets/add_visitor_btn.dart';
import 'package:civic_solution_mobile/presentation/visitor/widgets/add_visitor_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../config/global/app_global.dart';
import '../../config/utils/app_colors.dart';
import '../widgets/cstm_screen_title.dart';

class VisitorView extends StatelessWidget {
  const VisitorView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: CustomScreenTitle(
          colorScheme: colorScheme,
          labelText: 'Guests Entry',
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.appColor,
            size: screenWidth * 0.052,
          ),
        ),
      ),
      floatingActionButton: AddVisitorButton(
        size: screenWidth * 0.17,
        colorScheme: colorScheme,
          onPress: () {
          showModalBottomSheet(
             context: context,
             useRootNavigator: false,
            isScrollControlled: true,
            enableDrag: false,
              isDismissible: false,
              useSafeArea: true,
            builder: (BuildContext sheetContext) {
               return BlocProvider(
                 create: (_) => AddVisitorCubit(),
                 child: AddVisitorModal(colorScheme: colorScheme),
               );
            },
          );
        },
      ),
      body: SafeArea(
        child: BlocConsumer<VisitorCubit, VisitorState>(
          listener: (context, state) {},
          builder: (context, state) {
            return SizedBox();
          },
        ),
      ),
    );
  }
}
