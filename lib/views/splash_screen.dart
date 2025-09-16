import 'package:accendia/extensions/navigations.dart';
import 'package:accendia/services/local/shared_prefs.dart';
import 'package:accendia/utils/app_color.dart';
import 'package:accendia/views/onboard_screen.dart';
import 'package:accendia/widgets/bottom_navbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const id = "/splash_screen";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      checkLogin();
    });
  }

  void checkLogin() async {
    final isLogin = await PreferenceHandler.getLogin();
    Future.delayed(Duration(seconds: 3)).then((_) {
      if (!mounted) return;
      if (isLogin == true) {
        context.pushReplacementNamed(BottomNavbar.id);
      } else {
        context.pushNamed(OnboardScreen.id);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(
                    AppColor.backgroundSplash,
                    AppColor.barHome,
                    _controller.value,
                  )!,
                  AppColor.backgroundSplash,
                ],
              ),
            ),
            child: child,
          );
        },
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/logo_accendia_text.png", width: 300)
                  .animate()
                  .fadeIn(duration: 800.ms)
                  .scale(duration: 800.ms, curve: Curves.easeOutBack)
                  .then()
                  .scaleXY(
                    begin: 1.0,
                    end: 1.05,
                    duration: 600.ms,
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .scaleXY(begin: 1.05, end: 1.0, curve: Curves.easeInOut),
            ],
          ),
        ),
      ),
    );
  }
}
