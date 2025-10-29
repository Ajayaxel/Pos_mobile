import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  static const List<String> menuItems = [
    "Home",
    "Order",
    "Inventory",
    "KDS",
    "Reports",
    "Settings",
  ];

  static const List<IconData> menuIcons = [
    Icons.dashboard,
    Icons.shopping_cart_outlined,
    Icons.inventory_2_outlined,
    Icons.table_bar_outlined,
    Icons.bar_chart_outlined,
    Icons.settings_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Container(
      width: 220,
      color: themeProvider.isDarkMode ? const Color(0xFF111315) : Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo/Brand
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              "JUSTPOS",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: themeProvider.textColor,
              ),
            ),
          ),

          // Menu Items
          ...List.generate(menuItems.length, (index) {
            bool isSelected = selectedIndex == index;
            final selectedBgColor = themeProvider.isDarkMode 
                ? const Color(0xFF2A2D31) 
                : Colors.red.shade50;
            final unselectedColor = themeProvider.isDarkMode 
                ? const Color(0xFFE5E7EB) 
                : Colors.black87;
            
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: InkWell(
                onTap: () => onItemSelected(index),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected ? selectedBgColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 12,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        menuIcons[index],
                        color: isSelected ? Colors.red : unselectedColor,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        menuItems[index],
                        style: TextStyle(
                          color: isSelected ? Colors.red : unselectedColor,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),

          const Spacer(),

          // Logout Button
          Padding(
            padding: const EdgeInsets.only(left: 20, bottom: 20),
            child: InkWell(
              onTap: () {
                // Handle logout logic
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logout clicked")),
                );
              },
              child: Row(
                children: [
                  Icon(
                    Icons.logout_outlined, 
                    color: themeProvider.textColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Logout",
                    style: TextStyle(color: themeProvider.textColor),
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

