import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tyagi_homeo_clinic/screens/booking_list_screen.dart';
import 'package:tyagi_homeo_clinic/screens/contact_list_screen.dart';
import 'package:tyagi_homeo_clinic/utils/size_config.dart';
import 'package:tyagi_homeo_clinic/utils/text_style.dart';

class NavigatorScreen extends StatefulWidget {
  const NavigatorScreen({super.key});

  @override
  State<NavigatorScreen> createState() => _NavigatorScreenState();
}

class _NavigatorScreenState extends State<NavigatorScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;
  late final PageController _pageController;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    _pages = [BookingListScreen(), ContactListScreen()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      body: PageView(
        controller: _pageController,
        physics: const ClampingScrollPhysics(),
        onPageChanged: (index) => setState(() => _selectedIndex = index),
        children: _pages,
      ),

      // 👇 Bottom Nav
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(
          bottom: 20.h,
          left: screenWidth(percentage: 15),
          right: screenWidth(percentage: 15),
        ),
        height: 54.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100.r),
          color: Colors.black,
        ),
        child: Row(
          children: [
            _buildNavItem("Appointments", Icons.calendar_view_day_rounded, 0),
            _buildNavItem("Queries", Icons.contact_support, 1),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String title, IconData icon, int index) {
    final bool isSelected = _selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => _selectedIndex = index);
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
          );
        },
        behavior: HitTestBehavior.translucent,
        child:
            Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 20.w,
                    color: isSelected ? Colors.white : Colors.grey,
                  ),
                  boxH4(),
                  Text(
                    title,
                    style: context.bodyStyle.copyWith(
                      color: isSelected ? Colors.white : Colors.grey,
                    ),
                  ),
                ],
              ),
            ).paddingOnly(
              left: index == 0 ? 16.w : 0,
              right: index == 2 ? 16.w : 0,
            ),
      ),
    );
  }
}
