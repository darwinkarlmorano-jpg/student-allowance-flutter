import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../services/app_data.dart';
import '../widgets/app_widgets.dart';
import 'feature_pages.dart';
import 'login_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.data});
  final AppData data;
  @override State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: widget.data,
        builder: (context, _) {
          final data = widget.data;
          final pages = [
            HomePage(data: data, goTo: (index) => setState(() => _tab = index)),
            RecordsPage(data: data, type: 'Expenses'),
            SavingsPage(data: data),
            MorePage(data: data, onLogout: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => LoginScreen(data: data)), (_) => false)),
          ];
          return Scaffold(
            body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
            bottomNavigationBar: NavigationBar(
              height: 70,
              selectedIndex: _tab,
              onDestinationSelected: (index) => setState(() => _tab = index),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Expenses'),
                NavigationDestination(icon: Icon(Icons.savings_outlined), selectedIcon: Icon(Icons.savings), label: 'Savings'),
                NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view_rounded), label: 'More'),
              ],
            ),
          );
        },
      );
}
