import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class KdsScreen extends StatefulWidget {
  const KdsScreen({super.key});

  @override
  State<KdsScreen> createState() => _KdsScreenState();
}

class _KdsScreenState extends State<KdsScreen> {
  String selectedTab = 'All Order';

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Container(
      color: themeProvider.backgroundColor,
      child: Column(
        children: [
          // Tab Bar
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E2124) : const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                _buildTab('All Order', themeProvider),
                _buildTab('Cooking', themeProvider),
                _buildTab('Completed', themeProvider),
                _buildTab('Pending', themeProvider),
              ],
            ),
          ),

          // Orders Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth = (constraints.maxWidth - 32) / 3;
                    
                    final column1Cards = [0, 4];
                    final column2Cards = [1, 3, 5];
                    final column3Cards = [2, 6];
                    
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: cardWidth,
                          child: Column(
                            children: column1Cards.map((index) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: _buildOrderCard(index, themeProvider),
                            )).toList(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        
                        SizedBox(
                          width: cardWidth,
                          child: Column(
                            children: column2Cards.map((index) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: _buildOrderCard(index, themeProvider),
                            )).toList(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        
                        SizedBox(
                          width: cardWidth,
                          child: Column(
                            children: column3Cards.map((index) => Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: _buildOrderCard(index, themeProvider),
                            )).toList(),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title, ThemeProvider themeProvider) {
    final isSelected = selectedTab == title;
    final isDark = themeProvider.isDarkMode;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = title;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? (isDark ? const Color(0xFF374151) : Colors.white)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: isSelected && !isDark
                ? Border.all(color: const Color(0xFFE12601), width: 1.5)
                : null,
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected
                    ? (isDark ? Colors.white : const Color(0xFFE12601))
                    : themeProvider.subtitleColor,
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(int index, ThemeProvider themeProvider) {
    final isDark = themeProvider.isDarkMode;
    
    final orderTypes = [
      {'type': 'Cooking', 'table': '0005', 'icon': Icons.restaurant},
      {'type': 'Pending', 'table': 'Delivery', 'icon': Icons.delivery_dining},
      {'type': 'Completed', 'table': '0004', 'icon': Icons.restaurant},
      {'type': 'Completed', 'table': 'Take-Out', 'icon': Icons.shopping_bag},
      {'type': 'Completed', 'table': '0004', 'icon': Icons.restaurant},
      {'type': 'Completed', 'table': '0004', 'icon': Icons.restaurant},
      {'type': 'Pending', 'table': 'Delivery', 'icon': Icons.delivery_dining},
    ];

    final orderData = orderTypes[index % orderTypes.length];
    final isCompleted = orderData['type'] == 'Completed';

    return Container(
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFE12601),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order #45427',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '01:25 pm',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                Icon(
                  orderData['icon'] as IconData,
                  color: Colors.white,
                  size: 24,
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Table - ${orderData['table']}',
                      style: TextStyle(
                        color: themeProvider.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      orderData['type'] as String,
                      style: TextStyle(
                        color: themeProvider.subtitleColor,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                _buildOrderItems(index, themeProvider),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 16,right: 16, bottom: 8),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: isCompleted
                      ? (isDark ? const Color(0xFF166534) : const Color(0xFF86EFAC))
                      : Colors.transparent,
                  foregroundColor: isCompleted
                      ? (isDark ? const Color(0xFF86EFAC) : const Color(0xFF166534))
                      : const Color(0xFFE12601),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(
                      color: isCompleted
                          ? (isDark ? const Color(0xFF166534) : const Color(0xFF86EFAC))
                          : (isDark ? const Color(0xFF374151) : const Color(0xFFE12601)),
                      width: 1.5,
                    ),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  isCompleted ? 'Completed' : (index == 0 ? 'Mark Done' : 'Start Cooking'),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItems(int index, ThemeProvider themeProvider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (index == 0) ...[
          _buildOrderItem('x2', 'Grilled Chicken', themeProvider),
          _buildOrderItem('x1', 'Caesar Salad', themeProvider, note: 'No croutons'),
          _buildOrderItem('x3', 'Pasta Alfredo', themeProvider),
          _buildOrderItem('x1', 'Fish & Chips', themeProvider),
          _buildOrderItem('x2', 'Iced Tea', themeProvider),
          _buildOrderItem('x1', 'Steak', themeProvider, note: 'Medium rare'),
          _buildOrderItem('x1', 'Vegetable Biryani', themeProvider),
          _buildOrderItem('x1', 'Raita', themeProvider),
          _buildOrderItem('x4', 'Watermelon Juice', themeProvider, note: 'without sugar'),
        ] else if (index == 1) ...[
          _buildOrderItem('x2', 'Grilled Chicken', themeProvider),
          _buildOrderItem('x1', 'Caesar Salad', themeProvider, note: 'No croutons'),
          _buildOrderItem('x3', 'Pasta Alfredo', themeProvider),
     
        ] else if (index == 2) ...[
          _buildOrderItem('x2', 'Grilled Chicken', themeProvider),
          _buildOrderItem('x1', 'Caesar Salad', themeProvider, note: 'No croutons'),
          _buildOrderItem('x3', 'Pasta Alfredo', themeProvider),
          _buildOrderItem('x1', 'Fish & Chips', themeProvider),
          _buildOrderItem('x2', 'Iced Tea', themeProvider),
          _buildOrderItem('x1', 'Steak', themeProvider, note: 'Medium rare'),
        ] else if (index == 3) ...[
          _buildOrderItem('x2', 'Fish & Chips', themeProvider),
          _buildOrderItem('x1', 'Steak', themeProvider, note: 'Medium rare'),
          _buildOrderItem('x2', 'Iced Tea', themeProvider),
        ] else if (index == 4) ...[
          _buildOrderItem('x2', 'Grilled Chicken', themeProvider),
          _buildOrderItem('x1', 'Caesar Salad', themeProvider),
        ] else if (index == 5) ...[
          _buildOrderItem('x2', 'Grilled Chicken', themeProvider),
          _buildOrderItem('x1', 'Caesar Salad', themeProvider, note: 'No croutons'),
        ] else if (index == 6) ...[
          _buildOrderItem('x2', 'Grilled Chicken', themeProvider),
          _buildOrderItem('x1', 'Caesar Salad', themeProvider, note: 'No croutons'),
        ] else ...[
          _buildOrderItem('x2', 'Grilled Chicken', themeProvider),
          _buildOrderItem('x1', 'Caesar Salad', themeProvider),
        ],
      ],
    );
  }

  Widget _buildOrderItem(String quantity, String itemName, ThemeProvider themeProvider, {String? note}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                quantity,
                style: TextStyle(
                  color: themeProvider.textColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  itemName,
                  style: TextStyle(
                    color: themeProvider.textColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          if (note != null)
            Padding(
              padding: const EdgeInsets.only(left: 28, top: 2),
              child: Text(
                'Note: $note',
                style: TextStyle(
                  color: themeProvider.subtitleColor,
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

