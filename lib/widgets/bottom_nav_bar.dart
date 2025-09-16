import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      currentIndex: selectedIndex,
      onTap: onItemTapped,
      selectedItemColor: Colors.green.shade700,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      items: [
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            "assets/icons/dashboard.svg",
            height: 24.h,
            width: 24.w,
            colorFilter: ColorFilter.mode(
              selectedIndex == 0 ? Colors.green.shade700 : Colors.grey,
              BlendMode.srcIn,
            ),
          ),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            "assets/icons/crop.svg",
            height: 24.h,
            width: 24.w,
            colorFilter: ColorFilter.mode(
              selectedIndex == 1 ? Colors.green.shade700 : Colors.grey,
              BlendMode.srcIn,
            ),
          ),
          label: "Crops",
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            "assets/icons/tasks.svg",
            height: 24.h,
            width: 24.w,
            colorFilter: ColorFilter.mode(
              selectedIndex == 2 ? Colors.green.shade700 : Colors.grey,
              BlendMode.srcIn,
            ),
          ),
          label: "Tasks",
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            "assets/icons/expense.svg",
            height: 24.h,
            width: 24.w,
            colorFilter: ColorFilter.mode(
              selectedIndex == 3 ? Colors.green.shade700 : Colors.grey,
              BlendMode.srcIn,
            ),
          ),
          label: "Expenses",
        ),
        BottomNavigationBarItem(
          icon: SvgPicture.asset(
            "assets/icons/weather.svg",
            height: 24.h,
            width: 24.w,
            colorFilter: ColorFilter.mode(
              selectedIndex == 4 ? Colors.green.shade700 : Colors.grey,
              BlendMode.srcIn,
            ),
          ),
          label: "Weather",
        ),
      ],
    );
  }
}
