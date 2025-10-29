import 'package:flutter/material.dart';
import 'package:pos/components/settingconst/btn.dart';
import 'package:provider/provider.dart';
import '../../theme/theme_provider.dart';

class TableRoomConfigurationPage extends StatefulWidget {
  const TableRoomConfigurationPage({super.key});

  @override
  State<TableRoomConfigurationPage> createState() =>
      _TableRoomConfigurationPageState();
}

class _TableRoomConfigurationPageState
    extends State<TableRoomConfigurationPage> {
  // Sample data - replace with your actual data source
  final List<Map<String, dynamic>> tables = [
    {'name': 'Table 1', 'room': 'Main Hall', 'seats': 4, 'status': 'Available'},
    {'name': 'Table 1', 'room': 'Main Hall', 'seats': 4, 'status': 'Available'},
    {'name': 'Table 1', 'room': 'Main Hall', 'seats': 4, 'status': 'Available'},
    {'name': 'Table 1', 'room': 'Main Hall', 'seats': 4, 'status': 'Available'},
    {'name': 'Table 1', 'room': 'Main Hall', 'seats': 4, 'status': 'Available'},
    {'name': 'Table 1', 'room': 'Main Hall', 'seats': 4, 'status': 'Available'},
  ];

  final List<Map<String, dynamic>> serviceAreas = [
    {'name': 'Main Hall', 'tableCount': 3},
    {'name': 'Main Hall', 'tableCount': 3},
    {'name': 'Main Hall', 'tableCount': 3},
    {'name': 'Main Hall', 'tableCount': 3},
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final screenWidth = MediaQuery.of(context).size.width;
        final screenHeight = MediaQuery.of(context).size.height;
        final isTablet = screenWidth > 768;
        final isSmallScreen = screenWidth < 600;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Restaurant Tables',
                          style: TextStyle(
                            color: themeProvider.textColor,
                            fontSize: isSmallScreen ? 22 : (isTablet ? 32 : 28),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Manage your seating layout and dining areas',
                          style: TextStyle(
                            color: themeProvider.subtitleColor,
                            fontSize: isSmallScreen ? 12 : 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: isSmallScreen ? 40 : 48,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // Add table logic
                      },
                      icon: Icon(
                        Icons.add,
                        color: Colors.red,
                        size: isSmallScreen ? 16 : 20,
                      ),
                      label: Text(
                        isSmallScreen ? 'Add' : 'Add Table',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: isSmallScreen ? 14 : 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red, width: 1.5),
                        padding: EdgeInsets.symmetric(
                          horizontal: isSmallScreen ? 16 : 24,
                          vertical: isSmallScreen ? 8 : 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),

              // Tables Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemCount: tables.length,
                itemBuilder: (context, index) {
                  final table = tables[index];
                  return _buildTableCard(table);
                },
              ),
              const SizedBox(height: 12),

              // Service Areas Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Service Areas',
                    style: TextStyle(
                      color: themeProvider.textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ...serviceAreas.map(
                        (area) => Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: _buildServiceAreaChip(area),
                        ),
                      ),
                      Spacer(),
                      SizedBox(
                        height: 40,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Add service area logic
                          },
                          icon: const Icon(
                            Icons.add,
                            color: Colors.red,
                            size: 16,
                          ),
                          label: const Text(
                            'Add Service Area',
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Colors.red,
                              width: 1.5,
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ), // Space to ensure button is fully visible
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // Save Changes Button
              Align(alignment: Alignment.centerRight, child: SettingBtn()),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTableCard(Map<String, dynamic> table) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          decoration: BoxDecoration(
            color: themeProvider.isDarkMode
                ? Color(0xff2D2D2D)
                : Color(0xffF6F6F6),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        table['name'],
                        style: TextStyle(
                          color: themeProvider.textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        table['room'],
                        style: TextStyle(
                          color: themeProvider.subtitleColor,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF9ED3FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      table['status'],
                      style: const TextStyle(
                        color: Color(0xFF4A9FFF),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Seat ${table['seats']}',
                style: TextStyle(
                  color: themeProvider.subtitleColor,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 36,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Edit table logic
                        },
                        icon: Icon(
                          Icons.edit,
                          size: 16,
                          color: themeProvider.textColor,
                        ),
                        label: Text(
                          'Edit',
                          style: TextStyle(
                            color: themeProvider.iconColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themeProvider.isDarkMode
                              ? const Color(0xFF1A1A1A)
                              : const Color(0xffFFFFFF),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                            side: BorderSide.none,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 36,
                    width: 36,
                    child: Container(
                      decoration: BoxDecoration(
                        color: themeProvider.isDarkMode
                            ? const Color(0xFF1A1A1A)
                            : const Color(0xffFFFFFF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: IconButton(
                        onPressed: () {
                          // Delete table logic
                        },
                        icon: Icon(
                          Icons.delete_outline,
                          color: themeProvider.iconColor,
                          size: 16,
                        ),
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints(),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildServiceAreaChip(Map<String, dynamic> area) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return SizedBox(
          height: 40,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 8),
            decoration: BoxDecoration(
              color: themeProvider.isDarkMode
                  ? Color(0xff2D2D2D)
                  : Color(0xffF6F6F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '${area['name']}(${area['tableCount']})',
                style: TextStyle(
                  color: themeProvider.textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
