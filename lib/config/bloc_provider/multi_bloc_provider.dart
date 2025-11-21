import 'package:civic_solution_mobile/logic/camera/camera_cubit.dart';
import 'package:civic_solution_mobile/logic/visitor/visitor_cubit.dart';
import 'package:flutter/material.dart';
import '../../logic/login/login_cubit.dart';
import '../../logic/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProvideMultiBloc extends StatelessWidget {
  final Widget child;

  const ProvideMultiBloc({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => ThemeProvider()),
      MultiBlocProvider(providers: [
        BlocProvider(
          create: (context) => LoginCubit(),
        ),
        BlocProvider(
          create: (context) => CameraCubit(),
        ),
        BlocProvider(
          create: (context) => VisitorCubit(),
        ),
      ], child: child),
    ]);
  }
}