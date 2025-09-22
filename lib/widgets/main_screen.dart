import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_farm_mgmt/features/expenses/presentation/pages/expense_page.dart';
import 'package:smart_farm_mgmt/features/weather/presentation/pages/weather_page.dart';
import 'package:smart_farm_mgmt/features/dashboard/presentation/pages/dashboard_screen.dart';
import '../features/crop/bloc/crop_bloc.dart';
import '../features/crop/data/repository/crop_repository.dart';
import '../features/crop/presentation/pages/crop_page.dart';
import '../features/expenses/bloc/expense_bloc.dart';
import '../features/expenses/bloc/expense_event.dart';
import '../features/expenses/data/repository/expense_repository.dart';
import '../features/task/presentation/pages/task_page.dart';
import '../utils/token_helper.dart';
import 'bottom_nav_bar.dart';

// Import your pages

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  String? _farmId;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initFarmId();
  }

  Future<void> _initFarmId() async {
    final decoded = await getDecodedToken();
    if (decoded != null) {
      setState(() {
        _farmId = decoded['id']; // or another property if your farm ID is stored in user info
        _loading = false;
      });
    } else {
      setState(() => _loading = false);
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final List<Widget> _pages = [
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => CropBloc(CropRepository())..add(LoadCrops()),
          ),
          // BlocProvider(
          //   create: (_) => TaskBloc(TaskRepository())..add(LoadTasksEvent()),
          // ),
          // Add more BlocProviders if needed
        ],
        child: const DashboardScreen(),
      ),
      _farmId != null ? CropPage() : const Center(child: Text("No farm found")),
      TaskPage(),
      BlocProvider(
        create: (_) =>
        ExpenseBloc(RepositoryProvider.of<ExpenseRepository>(context))
          ..add(LoadExpenses()),
        child: ExpensesScreen(),
      ),
      WeatherPage(),
    ];

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}
