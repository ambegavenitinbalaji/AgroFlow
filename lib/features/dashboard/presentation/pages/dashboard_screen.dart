// dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../features/auth/bloc/auth_bloc.dart';
import '../../../../../features/auth/presentation/pages/login_page.dart';
import '../../../../../features/crop/bloc/crop_bloc.dart';
import '../widgets/custom_calendar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Smart Farm Dashboard",
          style: TextStyle(fontSize: 18.sp),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () {
              context.read<AuthBloc>().add(LogoutEvent());
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
                    (route) => false,
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Text(
                "Overview",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Dashboard cards
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              children: [
                BlocBuilder<CropBloc, CropState>(
                  builder: (context, state) {
                    if (state is CropLoading) {
                      return DashboardCard(
                        title: "Total Crops",
                        value: "...",
                        svgAsset: "assets/icons/crop.svg",
                        color: Colors.green,
                      );
                    } else if (state is CropLoaded) {
                      return DashboardCard(
                        title: "Total Crops",
                        value: state.crops.length.toString(),
                        svgAsset: "assets/icons/crop.svg",
                        color: Colors.green,
                      );
                    } else if (state is CropError) {
                      return DashboardCard(
                        title: "Total Crops",
                        value: "Error",
                        svgAsset: "assets/icons/crop.svg",
                        color: Colors.red,
                      );
                    }
                    return DashboardCard(
                      title: "Total Crops",
                      value: "0",
                      svgAsset: "assets/icons/crop.svg",
                      color: Colors.green,
                    );
                  },
                ),
                DashboardCard(
                  title: "Active Tasks",
                  value: "5",
                  svgAsset: "assets/icons/tasks.svg",
                  color: Colors.blue,
                ),
                DashboardCard(
                  title: "Total Expense",
                  value: "\$1,200",
                  svgAsset: "assets/icons/expense.svg",
                  color: Colors.orange,
                ),
                DashboardCard(
                  title: "Weather",
                  value: "Sunny 28°C",
                  svgAsset: "assets/icons/weather.svg",
                  color: Colors.purple,
                ),
              ],
            ),

            SizedBox(height: 16.h),

            // Calendar Title
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
              child: Text(
                "Calendar",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Month Calendar Widget
            MonthCalendarWidget(),
          ],
        ),
      ),
    );
  }
}

// Dashboard Card Widget
class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final String svgAsset;
  final Color color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.svgAsset,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CircleAvatar(
                  radius: 18.r,
                  backgroundColor: color.withOpacity(0.1),
                  child: SvgPicture.asset(
                    svgAsset,
                    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                    width: 20.w,
                    height: 20.h,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
