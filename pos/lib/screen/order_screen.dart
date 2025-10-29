import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _CategoryGridScreenState();
}

class _CategoryGridScreenState extends State<OrderScreen> {
  int selectedIndex = 0;
  int selectedOrderType = 0; // 0: Table, 1: Takeaway, 2: Delivery
  int selectedPaymentMethod = 0; // 0: Cash, 1: Debit Card, 2: Online

  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.coffee, 'title': 'Coffee', 'items': 12},
    {'icon': Icons.fastfood, 'title': 'Snacks', 'items': 12},
    {'icon': Icons.set_meal, 'title': 'Chicken', 'items': 12},
    {'icon': Icons.bakery_dining, 'title': 'Bread', 'items': 12},
    {'icon': Icons.set_meal_outlined, 'title': 'Fish', 'items': 12},
    {'icon': Icons.cake, 'title': 'Dessert', 'items': 12},
    {'icon': Icons.local_drink, 'title': 'Drinks', 'items': 12},
    {'icon': Icons.egg, 'title': 'Egg', 'items': 12},
  ];

  final List<Map<String, dynamic>> kitchenItems = [
    {'name': 'Espresso', 'price': 3.50},
    {'name': 'Cuppuccino', 'price': 3.50},
    {'name': 'Latte', 'price': 3.50},
    {'name': 'Americano', 'price': 3.50},
    {'name': 'Espresso', 'price': 3.50},
    {'name': 'Cuppuccino', 'price': 3.50},
    {'name': 'Latte', 'price': 3.50},
    {'name': 'Americano', 'price': 3.50},
  ];

  final List<Map<String, dynamic>> orderItems = [
    {'name': 'Espresso x2', 'price': 25.50},
    {'name': 'Espresso x2', 'price': 25.50},
    {'name': 'Espresso x2', 'price': 25.50},

  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        double subtotal = orderItems.fold(0, (sum, item) => sum + item['price']);
        double tax = subtotal * 0.05;
        double cgst = subtotal * 0.05;
        double gst = subtotal * 0.05;
        double total = subtotal + tax + cgst + gst;

        return Scaffold(
          backgroundColor: themeProvider.backgroundColor,
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // left side: top category grid + bottom order → kitchen cards (single unified scroll)
                Expanded(
                  flex: 2,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      // top category grid (2 rows, 8 cards)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: categories.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1,
                        ),
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          final isSelected = selectedIndex == index;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xffE12601)
                                    : themeProvider.cardColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: themeProvider.borderColor,
                                  width: 1,
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    category['icon'],
                                    size: 36,
                                    color: isSelected ? Colors.white : themeProvider.iconColor,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    category['title'],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : themeProvider.textColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${category['items']} Items',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white.withOpacity(0.9)
                                          : themeProvider.subtitleColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                     
                       Divider(
                        color: themeProvider.borderColor,
                        thickness: 1,
                      ),
                      const SizedBox(height: 20),

                        // bottom: Order → Kitchen cards grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemCount: kitchenItems.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            mainAxisExtent: 145,
                          ),
                          itemBuilder: (context, index) {
                            final item = kitchenItems[index];
                            final isActive = index % 4 == 0; // optional highlight

                            return Center(
                              child: SizedBox(
                                width: 133,
                                height: 141,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: themeProvider.cardColor,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isActive ? const Color(0xffE12601) : themeProvider.borderColor,
                                      width: 1,
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      // header: Order → Kitchen
                                      Row(
                                        children: [
                                          Text(
                                            'Order',
                                            style: TextStyle(
                                              color: themeProvider.textColor,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Icon(Icons.arrow_right_alt, size: 16, color: themeProvider.subtitleColor),
                                          const SizedBox(width: 6),
                                          Text(
                                            'Kitchen',
                                            style: TextStyle(
                                              color: themeProvider.textColor,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 8),

                                      // title + price
                                      Text(
                                        item['name'],
                                        style: TextStyle(
                                          color: themeProvider.textColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '\$${(item['price'] as double).toStringAsFixed(2)}',
                                        style: TextStyle(
                                          color: themeProvider.textColor,
                                          fontSize: 14,
                                        ),
                                      ),

                                      const SizedBox(height: 8),

                                      // quantity controls row
                                      Row(
                                        children: [
                                          _qtyButton(themeProvider, icon: Icons.remove),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Container(
                                              height: 32,
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                color: themeProvider.backgroundColor,
                                                borderRadius: BorderRadius.circular(6),
                                                border: Border.all(color: themeProvider.borderColor, width: 1),
                                              ),
                                              child: Text(
                                                '0',
                                                style: TextStyle(
                                                  color: themeProvider.textColor,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          _qtyButton(themeProvider, icon: Icons.add),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
          
                //  iwant add item on left side a 
           
          
                Expanded(
                  flex: 1, 
                  child: Padding(
                    padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        // Order Type Selector
                        Row(
                          children: [
                            Expanded(
                              child: _buildOrderTypeButton(
                                icon: Icons.table_restaurant,
                                label: 'Table 4',
                                isSelected: selectedOrderType == 0,
                                onTap: () => setState(() => selectedOrderType = 0),
                                themeProvider: themeProvider,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildOrderTypeButton(
                                icon: Icons.shopping_bag_outlined,
                                label: 'Takeaway',
                                isSelected: selectedOrderType == 1,
                                onTap: () => setState(() => selectedOrderType = 1),
                                themeProvider: themeProvider,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildOrderTypeButton(
                                icon: Icons.local_shipping_outlined,
                                label: 'Delivery',
                                isSelected: selectedOrderType == 2,
                                onTap: () => setState(() => selectedOrderType = 2),
                                themeProvider: themeProvider,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                    
                        // Order Items List
                        Expanded(
                          child: ListView.builder(
                            itemCount: orderItems.length,
                            itemBuilder: (context, index) {
                              final item = orderItems[index];
                              return Container(
                                
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: themeProvider.getOrderItemBackground(),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.delete_outline,
                                      color: themeProvider.subtitleColor,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        item['name'],
                                        style: TextStyle(
                                          color: themeProvider.textColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '\$${item['price'].toStringAsFixed(2)}',
                                      style: TextStyle(
                                        color: themeProvider.textColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                    
                        const SizedBox(height: 20),
                    
                        // Price Breakdown
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: themeProvider.getOrderItemBackground(),
                            borderRadius: BorderRadius.circular(8),
                          
                          ),
                          child: Column(children: [
                             _buildPriceRow('Subtotal', subtotal, themeProvider),
                        const SizedBox(height: 8),
                        _buildPriceRow('Tax 5%', tax, themeProvider),
                        const SizedBox(height: 8),
                        _buildPriceRow('CGST 5%', cgst, themeProvider),
                        const SizedBox(height: 8),
                        _buildPriceRow('GST 5%', gst, themeProvider),
                        const SizedBox(height: 12),
                        
                        Container(
                          height: 1,
                          color: themeProvider.borderColor,
                          margin: const EdgeInsets.symmetric(vertical: 12),
                        ),
                    
                        // Total
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total',
                              style: TextStyle(
                                color: themeProvider.textColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '\$${total.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: themeProvider.textColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                    
                        const SizedBox(height: 24),
                    
                        // Payment Method
                        Text(
                          'Payment Method',
                          style: TextStyle(
                            color: themeProvider.textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                    
                        Row(
                          children: [
                            Expanded(
                              child: _buildPaymentMethodButton(
                                icon: Icons.payments_outlined,
                                label: 'Cash',
                                isSelected: selectedPaymentMethod == 0,
                                onTap: () => setState(() => selectedPaymentMethod = 0),
                                themeProvider: themeProvider,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildPaymentMethodButton(
                                icon: Icons.credit_card,
                                label: 'Debit Card',
                                isSelected: selectedPaymentMethod == 1,
                                onTap: () => setState(() => selectedPaymentMethod = 1),
                                themeProvider: themeProvider,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildPaymentMethodButton(
                                icon: Icons.account_balance_wallet_outlined,
                                label: 'Online',
                                isSelected: selectedPaymentMethod == 2,
                                onTap: () => setState(() => selectedPaymentMethod = 2),
                                themeProvider: themeProvider,
                              ),
                            ),
                          ],
                        ),
                    
                        const SizedBox(height: 20),
                    
                        // Place Order Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () {
                              // Handle place order
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xffE12601),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Place Order',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                          ],),
                          
                        )
                       
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderTypeButton({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required ThemeProvider themeProvider,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xffE12601) : themeProvider.backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? const Color(0xffE12601) : themeProvider.borderColor,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : themeProvider.iconColor,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : themeProvider.textColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodButton({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required ThemeProvider themeProvider,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: themeProvider.backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? const Color(0xffE12601) : themeProvider.borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? const Color(0xffE12601) : themeProvider.iconColor,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color(0xffE12601) : themeProvider.textColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, ThemeProvider themeProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: themeProvider.textColor,
            fontSize: 16,
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: themeProvider.textColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _qtyButton(ThemeProvider themeProvider, {required IconData icon}) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: themeProvider.backgroundColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: themeProvider.borderColor, width: 1),
      ),
      child: Icon(
        icon,
        size: 16,
        color: themeProvider.textColor,
      ),
    );
  }
}
