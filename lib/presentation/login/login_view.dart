import 'package:civic_solution_mobile/logic/login/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: context.read<LoginCubit>().cnicController,
            focusNode: context.read<LoginCubit>().cnicFocusNode,
          ),
          TextButton(
            onPressed: () => context.read<LoginCubit>().checkCnic(),
            child: Text('Press'),
          ),
        ],
      ),
    );
  }
}
