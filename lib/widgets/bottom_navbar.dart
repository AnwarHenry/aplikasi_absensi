import 'package:accendia/utils/app_color.dart';
import 'package:accendia/views/home_screen.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});
  static const id = "/bottom_navbar";

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  int currentIndex = 0;
  static const List<Widget> widgetOptions = <Widget>[
    HomePage(),
    Center(child: Text("Halaman 2")),
    Center(child: Text("Halaman 3")),
    // Center(child: Text("Halaman 4")),
    // Center(child: Text("Halaman 5")),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: widgetOptions[currentIndex]),
      bottomNavigationBar: ConvexAppBar(
        curve: Curves.easeInOut,
        style: TabStyle.fixed,
        backgroundColor: AppColor.barHome,
        items: [
          TabItem(icon: Icons.home, title: "Home"),
          // TabItem(icon: Icons.history, title: "Riwayat"),
          TabItem(icon: Icons.fingerprint, title: "Absensi"),
          // TabItem(icon: Icons.bar_chart, title: "Laporan"),
          TabItem(icon: Icons.person, title: "Profil"),
        ],
        initialActiveIndex: 0,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
