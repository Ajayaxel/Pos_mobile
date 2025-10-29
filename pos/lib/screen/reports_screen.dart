import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _pieController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _pieAnimation;
  String selectedPeriod = 'Today';


  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _pieController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    _pieAnimation = CurvedAnimation(
      parent: _pieController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();
    _pieController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pieController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Container(

      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(themeProvider),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: _fadeAnimation,
              child: _buildMetricsGrid(themeProvider),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: _fadeAnimation,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: _buildDailySalesTrend(themeProvider),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 1,
                    child: _buildTotalSalesPieChart(themeProvider),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: _fadeAnimation,
              child: _buildTopSellingProducts(themeProvider),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeProvider themeProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Reports & Analytics',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: themeProvider.textColor,
          ),
        ),
        Row(
          children: [
            Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: themeProvider.cardColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: themeProvider.borderColor,
                ),
              ),
              child: DropdownButton<String>(
                value: selectedPeriod,
                dropdownColor: themeProvider.cardColor,
                underline: const SizedBox(),
                icon: Icon(
                  Icons.keyboard_arrow_down,
                  color: themeProvider.textColor,
                  size: 20,
                ),
                style: TextStyle(
                  color: themeProvider.textColor,
                  fontSize: 14,
                ),
                items: ['Today', 'This Week', 'This Month', 'This Year']
                    .map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    selectedPeriod = newValue!;
                    _fadeController.reset();
                    _pieController.reset();
                    _fadeController.forward();
                    _pieController.forward();
                  });
                },
              ),
            ),
            const SizedBox(width: 12),
            InkWell(
              onTap: () {
                // Download PDF functionality
              },
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: themeProvider.cardColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: themeProvider.borderColor,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Download PDF',
                      style: TextStyle(
                        color: themeProvider.textColor,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.download,
                      color: themeProvider.textColor,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricsGrid(ThemeProvider themeProvider) {
    return Row(
      children: [
        Expanded(
          child: _buildMetricCard(
            themeProvider,
            'Total Sales',
            '₹45,280',
            '+12% from yesterday',
            Colors.green,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricCard(
            themeProvider,
            'Total Orders',
            '156',
            '+8% from yesterday',
            Colors.green,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricCard(
            themeProvider,
            'Avg Order Value',
            '₹290',
            '+4% from yesterday',
            Colors.green,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildMetricCard(
            themeProvider,
            'Top Item',
            'Chicken',
            '+160 Sold',
            Colors.green,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard(
      ThemeProvider themeProvider, String title, String value, String change, Color changeColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: themeProvider.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: themeProvider.subtitleColor,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            change,
            style: TextStyle(
              color: changeColor,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailySalesTrend(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: themeProvider.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Sales Trend',
                style: TextStyle(
                  color: themeProvider.textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  _buildLegendItem(themeProvider, 'Current Week', Colors.red, '\$58,211'),
                  const SizedBox(width: 24),
                  _buildLegendItem(themeProvider, 'Previous Week', Colors.grey, '\$68,768'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 300,
            child: AnimatedBuilder(
              animation: _fadeAnimation,
              builder: (context, child) {
                return LineChart(
                  _createLineChartData(_fadeAnimation.value, themeProvider),
                  duration: const Duration(milliseconds: 0),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(ThemeProvider themeProvider, String label, Color color, String value) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: themeProvider.subtitleColor,
            fontSize: 13,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            color: themeProvider.textColor,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  LineChartData _createLineChartData(double animationValue, ThemeProvider themeProvider) {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 25000,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: themeProvider.borderColor,
            strokeWidth: 1,
          );
        },
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: (double value, TitleMeta meta) {
              const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
              if (value.toInt() >= 0 && value.toInt() < days.length) {
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    days[value.toInt()],
                    style: TextStyle(
                      color: themeProvider.subtitleColor,
                      fontSize: 12,
                    ),
                  ),
                );
              }
              return const Text('');
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 25000,
            reservedSize: 50,
            getTitlesWidget: (double value, TitleMeta meta) {
              return Text(
                '${(value / 1000).toInt()}k',
                style: TextStyle(
                  color: themeProvider.subtitleColor,
                  fontSize: 12,
                ),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 6,
      minY: 0,
      maxY: 100000,
      lineBarsData: [
        // Current Week (Red Line)
        LineChartBarData(
          spots: [
            FlSpot(0, 25000 * animationValue),
            FlSpot(1, 45000 * animationValue),
            FlSpot(2, 35000 * animationValue),
            FlSpot(3, 65000 * animationValue),
            FlSpot(4, 55000 * animationValue),
            FlSpot(5, 70000 * animationValue),
            FlSpot(6, 75000 * animationValue),
          ],
          isCurved: true,
          color: Colors.red,
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
        ),
        // Previous Week (Dashed Grey Line)
        LineChartBarData(
          spots: [
            FlSpot(0, 30000 * animationValue),
            FlSpot(1, 40000 * animationValue),
            FlSpot(2, 48000 * animationValue),
            FlSpot(3, 35000 * animationValue),
            FlSpot(4, 30000 * animationValue),
            FlSpot(5, 50000 * animationValue),
            FlSpot(6, 65000 * animationValue),
          ],
          isCurved: true,
          color: Colors.grey,
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(show: false),
          dashArray: [5, 5],
        ),
      ],
    );
  }

  Widget _buildTotalSalesPieChart(ThemeProvider themeProvider) {
    return Container(

      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: themeProvider.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Sales',
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 200,
            child: AnimatedBuilder(
              animation: _pieAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: 0.7 + (_pieAnimation.value * 0.3),
                  child: Opacity(
                    opacity: _pieAnimation.value.clamp(0.0, 1.0),
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 60,
                        startDegreeOffset: -90,
                        sections: _createPieChartSections(_pieAnimation.value),
                        pieTouchData: PieTouchData(
                          touchCallback: (FlTouchEvent event, pieTouchResponse) {
                            // Add touch interaction
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 32),
          AnimatedBuilder(
            animation: _pieAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: _pieAnimation.value.clamp(0.0, 1.0),
                child: Column(
                  children: [
                    _buildPaymentMethodItem(themeProvider, 'Cash', Colors.white, '\$300.56'),
                    const SizedBox(height: 12),
                    _buildPaymentMethodItem(themeProvider, 'Card', const Color(0xFFFFEB3B), '\$135.18'),
                    const SizedBox(height: 12),
                    _buildPaymentMethodItem(themeProvider, 'UPI', const Color(0xFF81C784), '\$78.02'),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  List<PieChartSectionData> _createPieChartSections(double animationValue) {
    final cashValue = 300.56;
    final cardValue = 135.18;
    final upiValue = 78.02;
    final total = cashValue + cardValue + upiValue;

    // Smooth radius animation with easing
    final animatedRadius = 30 + (10 * animationValue);

    return [
      PieChartSectionData(
        color: Colors.white,
        value: (cashValue / total * 100) * animationValue,
        title: '',
        radius: animatedRadius,
        borderSide: const BorderSide(
          color: Color(0xFF1A1A1A),
          width: 2,
        ),
      ),
      PieChartSectionData(
        color: const Color(0xFFFFEB3B),
        value: (cardValue / total * 100) * animationValue,
        title: '',
        radius: animatedRadius,
        borderSide: const BorderSide(
          color: Color(0xFF1A1A1A),
          width: 2,
        ),
      ),
      PieChartSectionData(
        color: const Color(0xFF81C784),
        value: (upiValue / total * 100) * animationValue,
        title: '',
        radius: animatedRadius,
        borderSide: const BorderSide(
          color: Color(0xFF1A1A1A),
          width: 2,
        ),
      ),
    ];
  }

  Widget _buildPaymentMethodItem(ThemeProvider themeProvider, String method, Color color, String amount) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          method,
          style: TextStyle(
            color: themeProvider.textColor,
            fontSize: 14,
          ),
        ),
        const Spacer(),
        Text(
          amount,
          style: TextStyle(
            color: themeProvider.textColor,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildTopSellingProducts(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: themeProvider.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: themeProvider.borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Selling Products',
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
              3: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                children: [
                  _buildTableHeader(themeProvider, 'Name'),
                  _buildTableHeader(themeProvider, 'Price'),
                  _buildTableHeader(themeProvider, 'Quantity'),
                  _buildTableHeader(themeProvider, 'Amount'),
                ],
              ),
              _buildProductRow(themeProvider, 'Grilled Chicken', '\$79.49', '82', '\$6,518.18'),
              _buildProductRow(themeProvider, 'Pasta', '\$128.50', '37', '\$4,754.50'),
              _buildProductRow(themeProvider, 'Steak', '\$39.99', '64', '\$2,559.36'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader(ThemeProvider themeProvider, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        text,
        style: TextStyle(
          color: themeProvider.subtitleColor,
          fontSize: 13,
        ),
      ),
    );
  }

  TableRow _buildProductRow(
      ThemeProvider themeProvider, String name, String price, String quantity, String amount) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            name,
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: 14,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            price,
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: 14,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            quantity,
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: 14,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            amount,
            style: TextStyle(
              color: themeProvider.textColor,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
