import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
 HomeScreen({super.key});
      final List<Map<String, String>> outOfStockItems = [
      {'name': 'Espresso', 'time': '04:00pm'},
      {'name': 'Latte', 'time': '04:00pm'},
      {'name': 'Espresso', 'time': '04:00pm'},
      {'name': 'Latte', 'time': '04:00pm'},
      {'name': 'Espresso', 'time': '04:00pm'},
      {'name': 'Latte', 'time': '04:00pm'},
      {'name': 'Espresso', 'time': '04:00pm'},
    ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Section - Dashboard Cards and Action Buttons
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left side - 3 Dashboard Cards
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildDashboardCard(
                            context,
                            themeProvider,
                            title: "Today's Sales",
                            value: "₹45,280",
                            change: "+12% from yesterday",
                            changeColor: Color(0xff00BA28),
                            backgroundColor: const Color(0xFFF0FDF4),
                            icon: Container(
                              width: 30,
                              height: 30,
                              decoration: const BoxDecoration(
                                color: Color(0xFF22C55E),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.attach_money,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                                  
                        // Active Orders Card
                        Expanded(
                          child: _buildDashboardCard(
                            context,
                            themeProvider,
                            title: "Active Orders",
                            value: "12",
                            change: "8 pending",
                            changeColor: const Color(0xFF3B82F6),
                            backgroundColor: const Color(0xFFEFF6FF),
                            icon: Container(
                              width: 30,
                              height: 30,
                              decoration: const BoxDecoration(
                                color: Color(0xFF3B82F6),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.shopping_cart_outlined,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                                  
                        const SizedBox(width: 16),
                                  
                        // Inventory Alerts Card
                        Expanded(
                          child: _buildDashboardCard(
                            context,
                            themeProvider,
                            title: "Inventory Alerts",
                            value: "7",
                            change: "Low stock",
                            changeColor: Colors.red,
                            backgroundColor: const Color(0xFFFEF3C7),
                            icon: Container(
                              width: 30,
                              height: 30,
                              decoration: const BoxDecoration(
                                color: Color(0xFFF59E0B),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.warning_amber_outlined,
                                color: Colors.white,
                                  size: 18,
                                ),
                            ),
                          ),
                        ),
                     
                      ],
                    ),
                    SizedBox(height: 24),
                          _buildRecentOrdersSection(context, themeProvider),
                  ],
                ),
              ),

              const SizedBox(width: 24),

              // Right side - Action Buttons
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildActionButtonsSection(context, themeProvider),
                    const SizedBox(height: 24),
                    _buildOutOfStockSection(context, themeProvider),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Bottom Section - Recent Orders and Out of Stock
        

        ],
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context,
    ThemeProvider themeProvider, {
    required String title,
    required String value,
    required String change,
    required Color changeColor,
    required Color backgroundColor,
    required Widget icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.getDashboardCardBackground(backgroundColor),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: themeProvider.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: themeProvider.textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              icon,
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            change,
            style: TextStyle(
              fontSize: 14,
              color: changeColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentOrdersSection(
    BuildContext context,
    ThemeProvider themeProvider,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: themeProvider.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Recent Orders",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: themeProvider.textColor,
            ),
          ),
          const SizedBox(height: 16),
          ...List.generate(8, (index) {
            final orders = [
              {
                "table": "T5",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "Ready",
                "statusSub": "Ready To Serve",
                "statusColor": Colors.blue,
                "icon": Icons.check_circle_outline,
              },
              {
                "table": "T2",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "In Progress",
                "statusSub": "Cooking Now",
                "statusColor": const Color(0xFFF59E0B),
                "icon": Icons.access_time,
              },
              {
                "table": "T3",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "Ready",
                "statusSub": "Ready To Serve",
                "statusColor": Colors.blue,
                "icon": Icons.check_circle_outline,
              },
              {
                "table": "T8",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "Ready",
                "statusSub": "Ready To Serve",
                "statusColor": Colors.blue,
                "icon": Icons.check_circle_outline,
              },
              {
                "table": "T11",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "In Progress",
                "statusSub": "Cooking Now",
                "statusColor": const Color(0xFFF59E0B),
                "icon": Icons.access_time,
              },
              {
                "table": "T6",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "Completed",
                "statusSub": "Waiting for payment",
                "statusColor": Colors.green,
                "icon": Icons.check_circle_outline,
              },
              {
                "table": "T11",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "In Progress",
                "statusSub": "Cooking Now",
                "statusColor": const Color(0xFFF59E0B),
                "icon": Icons.access_time,
              },
              {
                "table": "T11",
                "customer": "John Mathew",
                "items": "3 Items, Dine-In",
                "status": "In Progress",
                "statusSub": "Cooking Now",
                "statusColor": const Color(0xFFF59E0B),
                "icon": Icons.access_time,
              },
            ];

            final order = orders[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: themeProvider.getOrderItemBackground(),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: themeProvider.borderColor),
              ),
              child: Row(
                children: [
                  // Table Number
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        order["table"] as String,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Customer Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order["customer"] as String,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: themeProvider.textColor,
                          ),
                        ),
                        Text(
                          order["items"] as String,
                          style: TextStyle(
                            fontSize: 14,
                            color: themeProvider.subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Order Status
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            order["icon"] as IconData,
                            color: order["statusColor"] as Color,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            order["status"] as String,
                            style: TextStyle(
                              fontSize: 14,
                              color: order["statusColor"] as Color,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        order["statusSub"] as String,
                        style: TextStyle(
                          fontSize: 12,
                          color: themeProvider.subtitleColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildActionButtonsSection(
    BuildContext context,
    ThemeProvider themeProvider,
  ) {
    final buttonBgColor = themeProvider.isDarkMode
        ? const Color(0xFF2A2D31)
        : const Color(0xFFFFF5F5);
    final buttonBorderColor = themeProvider.isDarkMode
        ? const Color(0xFF374151)
        : const Color(0xFFFFE4E1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // New Order Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            icon: const Icon(Icons.add, size: 20),
            label: const Text(
              "New Order",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Reprint Bill Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonBgColor,
              foregroundColor: Colors.red,
              side: BorderSide(color: buttonBorderColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Reprint Bill",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Checkout Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonBgColor,
              foregroundColor: Colors.red,
              side: BorderSide(color: buttonBorderColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Checkout",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Send to Kitchen Button
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonBgColor,
              foregroundColor: Colors.red,
              side: BorderSide(color: buttonBorderColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Send to Kitchen",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOutOfStockSection(
    BuildContext context,
    ThemeProvider themeProvider,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: themeProvider.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Out of Stock",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: themeProvider.textColor,
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  "Notify Inventory",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          Divider(color: themeProvider.borderColor),
          const SizedBox(height: 5),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: outOfStockItems.length,
            separatorBuilder: (context, index) => Divider(
              color: themeProvider.borderColor,
              height: 24,
              thickness: 0.8,
            ),
            itemBuilder: (context, index) {
              final item = outOfStockItems[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name']!,
                    style: TextStyle(
                      color: themeProvider.textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        'Available on ',
                        style: TextStyle(
                          color: themeProvider.subtitleColor,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        item['time']!,
                        style: const TextStyle(
                          color: Color(0xff00BA28),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
