import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  // Sample data
  final List<Map<String, dynamic>> inventoryItems = [
    {
      'name': 'Chicken Breast',
      'category': 'Meat',
      'quantity': '12 kg',
      'threshold': '20 kg',
      'status': 'Critical',
    },
    {
      'name': 'Pasta',
      'category': 'Dry Goods',
      'quantity': '120 kg',
      'threshold': '50 kg',
      'status': 'Good',
    },
    {
      'name': 'Olive Oil',
      'category': 'Oil',
      'quantity': '35L',
      'threshold': '25L',
      'status': 'Good',
    },
    {
      'name': 'Onions',
      'category': 'Vegetable',
      'quantity': '45 kg',
      'threshold': '50 kg',
      'status': 'Low Stock',
    },
    {
      'name': 'Chicken Breast',
      'category': 'Meat',
      'quantity': '12 kg',
      'threshold': '20 kg',
      'status': 'Critical',
    },
    {
      'name': 'Olive Oil',
      'category': 'Oil',
      'quantity': '35L',
      'threshold': '25L',
      'status': 'Good',
    },
    {
      'name': 'Onions',
      'category': 'Vegetable',
      'quantity': '45 kg',
      'threshold': '50 kg',
      'status': 'Low Stock',
    },
    {
      'name': 'Chicken Breast',
      'category': 'Meat',
      'quantity': '12 kg',
      'threshold': '20 kg',
      'status': 'Critical',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final screenHeight = MediaQuery.of(context).size.height;
    
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Cards Row
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    themeProvider,
                    'Total Items',
                    '285 SKUs',
                    Icons.inventory_2_outlined,
                    Colors.green,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    themeProvider,
                    'Low Stock',
                    '7 Items',
                    Icons.warning_amber_outlined,
                    Colors.red,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    themeProvider,
                    'Inventory Value',
                    '₹2,45,680',
                    Icons.store_outlined,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 16),
                SizedBox(
                  width: 200,
                  height: 100,
                  child: ElevatedButton(
                    onPressed: () {
                      // Add item action
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE53935),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      '+ Add Item',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Inventory Items Section
            Text(
              'Inventory Items',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: themeProvider.textColor,
              ),
            ),
            const SizedBox(height: 16),
            // Table
            Container(
              height: screenHeight - 250, // Dynamic height based on screen
              decoration: BoxDecoration(
                color: themeProvider.cardColor,
                borderRadius: BorderRadius.circular(8),
              
              ),
              child: Column(
                children: [
                  // Table Header
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: themeProvider.isDarkMode 
                          ? const Color(0xFF2A2D31) 
                          : Colors.grey.shade50,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Item Name',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: themeProvider.textColor,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Category',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: themeProvider.textColor,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            'Quantity',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: themeProvider.textColor,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            'Threshold',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: themeProvider.textColor,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            'Status',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: themeProvider.textColor,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            'Action',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: themeProvider.textColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Table Body
                  Expanded(
                    child: ListView.builder(
                      itemCount: inventoryItems.length,
                      itemBuilder: (context, index) {
                        final item = inventoryItems[index];
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                   
                         
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  item['name'],
                                  style: TextStyle(
                                    color: themeProvider.subtitleColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  item['category'],
                                  style: TextStyle(
                                    color: themeProvider.subtitleColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Text(
                                  item['quantity'],
                                  style: TextStyle(
                                    color: themeProvider.subtitleColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Text(
                                  item['threshold'],
                                  style: TextStyle(
                                    color: themeProvider.subtitleColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: _buildStatusBadge(item['status']),
                              ),
                              Expanded(
                                flex: 1,
                                child: TextButton(
                                  onPressed: () {
                                    // Update action
                                  },
                                  child: Text(
                                    'Update',
                                    style: TextStyle(
                                      color: themeProvider.subtitleColor,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    ThemeProvider themeProvider,
    String title,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 100,
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: themeProvider.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: themeProvider.subtitleColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                icon,
                color: iconColor,
                size: 22,
              ),
            ],
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color backgroundColor;
    Color textColor;

    switch (status) {
      case 'Critical':
        backgroundColor = const Color(0xFFFFCDD2);
        textColor = const Color(0xFFC62828);
        break;
      case 'Low Stock':
        backgroundColor = const Color(0xFFFFF9C4);
        textColor = const Color(0xFFF57F17);
        break;
      case 'Good':
        backgroundColor = const Color(0xFFC8E6C9);
        textColor = const Color(0xFF2E7D32);
        break;
      default:
        backgroundColor = Colors.grey.shade200;
        textColor = Colors.grey.shade800;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

