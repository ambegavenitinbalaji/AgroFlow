import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_farm_mgmt/widgets/splash_screen.dart';

import 'features/crop/bloc/crop_bloc.dart';
import 'features/crop/data/repository/crop_repository.dart';
import 'features/expenses/bloc/expense_bloc.dart';
import 'features/expenses/bloc/expense_event.dart';
import 'features/expenses/data/repository/expense_repository.dart';
import 'features/task/bloc/task_bloc.dart';
import 'features/task/data/repository/task_repository.dart';
import 'repositories/farm_repository.dart';

import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/data/repository/auth_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // base design size (iPhone X)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiRepositoryProvider(
          providers: [
            RepositoryProvider(create: (_) => FarmRepository()),
            RepositoryProvider(create: (_) => TaskRepository()),
            RepositoryProvider(create: (_) => AuthRepository()),
            RepositoryProvider(create: (_) => CropRepository()),
            RepositoryProvider(create: (_) => ExpenseRepository())
          ],
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    TaskBloc(context.read<TaskRepository>())..add(LoadTasks()),
              ),
              BlocProvider(
                create: (context) =>
                    AuthBloc(context.read<AuthRepository>())
                      ..add(CheckAuthEvent()),
              ),
              BlocProvider(
                create: (context) =>
                    CropBloc(context.read<CropRepository>())..add(LoadCrops()),
              ),
              BlocProvider(
                create: (context) => ExpenseBloc(
                  RepositoryProvider.of<ExpenseRepository>(context),
                )..add(LoadExpenses()),
              ),
            ],
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              title: "Smart Farm Dashboard",
              theme: ThemeData(
                scaffoldBackgroundColor: Colors.white,
                primarySwatch: Colors.green,
                textTheme: GoogleFonts.poppinsTextTheme(
                  Theme.of(context).textTheme,
                ),
              ),
              home: const SplashScreen(),
            ),
          ),
        );
      },
    );
  }
}
