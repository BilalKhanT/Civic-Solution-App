import 'package:civic_solution_mobile/config/local/preferences/secure_preferences.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/bloc_provider/multi_bloc_provider.dart';
import 'config/global/app_global.dart';
import 'config/route/router.dart';
import 'logic/theme/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeApp();
  runApp(const ProvideMultiBloc(child: MyApp()));
}

Future<void> initializeApp() async {
  await SecurePreferences.init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    screenHeight = MediaQuery.sizeOf(context).height;
    screenWidth = MediaQuery.sizeOf(context).width;
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Listener(
      onPointerDown: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: MaterialApp.router(
        theme: themeProvider.themeData,
        routerConfig: router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
