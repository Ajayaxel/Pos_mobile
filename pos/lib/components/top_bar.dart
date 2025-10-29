import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          // Search Bar
          Container(
            width: 320,
            height: 40,
            decoration: BoxDecoration(
              color: themeProvider.searchBarColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: themeProvider.borderColor),
            ),
            child: TextField(
              style: TextStyle(color: themeProvider.textColor),
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: themeProvider.subtitleColor),
                prefixIcon: Icon(
                  Icons.search, 
                  color: themeProvider.iconColor, 
                  size: 25,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
              ),
            ),
          ),

          const SizedBox(width: 24),
          const Spacer(),

          // Right side icons
          Row(
            children: [
              // Dark mode toggle
              CircleAvatar(
                backgroundColor: themeProvider.searchBarColor,
                child: IconButton(
                  onPressed: () {
                    themeProvider.toggleTheme();
                  },
                  icon: Icon(
                    themeProvider.isDarkMode 
                      ? Icons.light_mode_outlined 
                      : Icons.dark_mode_outlined,
                    color: themeProvider.iconColor,
                    size: 24,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Notifications
              CircleAvatar(
                backgroundColor: themeProvider.searchBarColor,
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.notifications_outlined,
                    color: themeProvider.iconColor,
                    size: 24,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              // Profile Picture
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: themeProvider.borderColor,
                ),
                child: Icon(
                  Icons.person,
                  color: themeProvider.subtitleColor,
                  size: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
