import 'package:accendia/extensions/navigations.dart';
import 'package:accendia/utils/app_color.dart';
import 'package:accendia/utils/app_image.dart';
import 'package:accendia/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});
  static const id = "/onboard_screen";

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  final PageController _controller = PageController();
  int currentPage = 0;
  bool onLastPage = false;

  Widget buildPage({
    required String image,
    required String title,
    required String subtitle,
  }) {
    return Column(
      children: [
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Image.asset(image, fit: BoxFit.contain),
          ),
        ),
        Expanded(
          flex: 3,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColor.textAuth,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "Montserrat",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textAuth2,
                    height: 1.5,
                  ),
                ),

                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmoothPageIndicator(
                      controller: _controller,
                      count: 3,
                      effect: WormEffect(
                        dotHeight: 8,
                        dotWidth: 8,
                        spacing: 8,
                        activeDotColor: AppColor.barHome,
                        dotColor: Colors.grey.shade400,
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.barHome,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (onLastPage) {
                          context.push(LoginScreen());
                        } else {
                          _controller.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        }
                      },

                      child: Text(
                        onLastPage ? "Get Started" : "Next",
                        style: const TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundAuth,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "${currentPage + 1}",
                          style: TextStyle(
                            fontFamily: "Montserrat",
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColor.textAuth,
                          ),
                        ),
                        TextSpan(
                          text: "/3",
                          style: TextStyle(
                            fontFamily: "Montserrat",
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColor.textAuth2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => _controller.jumpToPage(2),
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textAuth2,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // PageView
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                    onLastPage = index == 2;
                  });
                },
                children: [
                  buildPage(
                    image: AppImage.clock,
                    title: "Welcome to the HR Application",
                    subtitle:
                        "Welcome to HRD App! Elevate your attendance experience with ease and efficiency! Begin your productive journey today!",
                  ),
                  buildPage(
                    image: AppImage.calender,
                    title: "Seamless design and feature improvement",
                    subtitle:
                        "Simplify your HR processes and enhance your workflow with our intuitive features designed for ultimate flexibility.",
                  ),
                  buildPage(
                    image: AppImage.appointment,
                    title: "All employee duty in one app!",
                    subtitle:
                        "Ready for peak productivity? Let's dive in and elevate your efficiency!",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
