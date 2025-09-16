import 'package:accendia/utils/app_color.dart';
import 'package:accendia/views/onboard_screen.dart';
import 'package:accendia/views/splash_screen.dart';
import 'package:accendia/widgets/bottom_navbar.dart';
import 'package:flutter/material.dart';

void main() {
  // initializeDateFormatting("id_ID");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColor.backgroundSplash),
      ),
      debugShowCheckedModeBanner: false,
      title: 'Accendia',
      initialRoute: SplashScreen.id,
      routes: {
        SplashScreen.id: (context) => SplashScreen(),
        OnboardScreen.id: (context) => OnboardScreen(),
        BottomNavbar.id: (context) => BottomNavbar(),
      },
      // home: RegisterScreen(),
    );
  }
}
