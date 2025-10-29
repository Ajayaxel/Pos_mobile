import 'package:flutter/material.dart';
import 'package:pos/components/sidebar.dart';
import 'package:pos/components/top_bar.dart';
import 'package:pos/screen/home_screen.dart';
import 'package:pos/screen/order_screen.dart';
import 'package:pos/screen/inventory_screen.dart';
import 'package:pos/screen/kds_screen.dart';
import 'package:pos/screen/reports_screen.dart';
import 'package:pos/screen/settings_screen.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;

  Widget getScreen(int index) {
    switch (index) {
      case 0:
        return  HomeScreen();
      case 1:
        return  OrderScreen();
      case 2:
        return const InventoryScreen();
      case 3:
        return const KdsScreen();
      case 4:
        return const ReportsScreen();
      case 5:
        return const SettingsScreen();
      default:
        return  HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      body: Row(
        children: [
          // Sidebar Component
          Sidebar(
            selectedIndex: selectedIndex,
            onItemSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
          ),

          // Main Content Area with Top Bar
          Expanded(
            child: Container(
              color: themeProvider.backgroundColor,
              child: Column(
                children: [
                  // Top Bar
                  const TopBar(),
                  
                  // Screen Content
                  Expanded(
                    child: getScreen(selectedIndex),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

