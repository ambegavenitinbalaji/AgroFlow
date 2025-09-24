// dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_farm_mgmt/features/crop/presentation/pages/crop_page.dart';
import 'package:smart_farm_mgmt/features/task/presentation/pages/task_page.dart';
import '../../../../../features/auth/bloc/auth_bloc.dart';
import '../../../../../features/auth/presentation/pages/login_page.dart';
import '../../../../../features/crop/bloc/crop_bloc.dart';
import '../../../expenses/bloc/expense_bloc.dart';
import '../../../expenses/bloc/expense_state.dart';
import '../../../task/bloc/task_bloc.dart';
import '../widgets/custom_calendar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("Smart Farm Dashboard", style: TextStyle(fontSize: 18.sp)),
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
      // ✅ Drawer added here
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.green),
              child: Text(
                "Smart Farm",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text("Dashboard"),
              onTap: () {
                Navigator.pop(context); // close drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.agriculture),
              title: const Text("Crops"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => CropPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.task),
              title: const Text("Tasks"),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => TaskPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.attach_money),
              title: const Text("Expenses"),
              onTap: () {

              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                // Navigate to Settings Screen
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overview title
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Text(
                "Overview",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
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
                BlocBuilder<TaskBloc, TaskState>(
                  builder: (context, state) {
                    if (state is TaskLoading) {
                      return DashboardCard(
                        title: "Active Tasks",
                        value: "...",
                        svgAsset: "assets/icons/tasks.svg",
                        color: Colors.blue,
                      );
                    } else if (state is TaskLoaded) {
                      // Filter active tasks (pending)
                      final activeTasks = state.tasks.where((t) => t.status == "pending").toList();
                      return DashboardCard(
                        title: "Active Tasks",
                        value: activeTasks.length.toString(),
                        svgAsset: "assets/icons/tasks.svg",
                        color: Colors.blue,
                      );
                    } else if (state is TaskError) {
                      return DashboardCard(
                        title: "Active Tasks",
                        value: "Error",
                        svgAsset: "assets/icons/tasks.svg",
                        color: Colors.red,
                      );
                    }
                    return DashboardCard(
                      title: "Active Tasks",
                      value: "0",
                      svgAsset: "assets/icons/tasks.svg",
                      color: Colors.blue,
                    );
                  },
                ),
                BlocBuilder<ExpenseBloc, ExpenseState>(
                  builder: (context, state) {
                    if (state is ExpenseLoading) {
                      return DashboardCard(
                        title: "Total Expense",
                        value: "...",
                        svgAsset: "assets/icons/expense.svg",
                        color: Colors.orange,
                      );
                    } else if (state is ExpenseLoaded) {
                      final totalExpense = state.expenses.fold<double>(
                        0.0,
                        (sum, expense) => sum + expense.amount,
                      );
                      return DashboardCard(
                        title: "Total Expense",
                        value: "₹${totalExpense.toStringAsFixed(0)}",
                        svgAsset: "assets/icons/expense.svg",
                        color: Colors.orange,
                      );
                    } else if (state is ExpenseError) {
                      return DashboardCard(
                        title: "Total Expense",
                        value: "Error",
                        svgAsset: "assets/icons/expense.svg",
                        color: Colors.red,
                      );
                    }
                    return DashboardCard(
                      title: "Total Expense",
                      value: "₹0",
                      svgAsset: "assets/icons/expense.svg",
                      color: Colors.orange,
                    );
                  },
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
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
            ),

            // Month Calendar Widget
            MonthCalendarWidget(),

            SizedBox(height: 16.h),

            // Quick Actions
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                "Quick Actions",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 12.h),

            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _QuickActionButton(
                  label: "Add Task",
                  icon: Icons.task_alt,
                  onPressed: () {
                    // Navigate to Add Task Screen
                  },
                ),
                _QuickActionButton(
                  label: "Add Crops",
                  icon: Icons.agriculture,
                  onPressed: () {
                    // Navigate to Add Crops Screen
                  },
                ),
                _QuickActionButton(
                  label: "Add Expense",
                  icon: Icons.attach_money,
                  onPressed: () {
                    // Navigate to Add Expense Screen
                  },
                ),
              ],
            ),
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
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// Quick Action Button Widget
class _QuickActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _QuickActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 7.w, vertical: 4.h),
      child: SizedBox(
        width: double.infinity, // full width inside margin
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 14.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
          icon: Icon(icon, size: 22.sp),
          label: Text(
            label,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
          ),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
