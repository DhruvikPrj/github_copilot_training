import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/report_page.dart';
import 'store/user_slice.dart';
import 'package:provider/provider.dart';
import 'constants/index.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserSlice(),
      child: MaterialApp(
        title: AppStrings.appTitle,
        theme: ThemeData(primarySwatch: Colors.blue),
        initialRoute: AppStrings.loginRoute,
        routes: {
          AppStrings.loginRoute: (context) => const LoginPage(),
          AppStrings.homeRoute: (context) => const HomePage(),
          AppStrings.reportRoute: (context) => const ReportPage(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}
