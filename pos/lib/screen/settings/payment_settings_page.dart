import 'package:flutter/material.dart';
import 'package:pos/components/settingconst/btn.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:pos/screen/settings/settings_widgets.dart';

class PaymentSettingsPage extends StatefulWidget {
  const PaymentSettingsPage({super.key});

  @override
  State<PaymentSettingsPage> createState() => _PaymentSettingsPageState();
}

class _PaymentSettingsPageState extends State<PaymentSettingsPage> {
  // Payment method toggles
  bool cashEnabled = true;
  bool cardEnabled = true;
  bool upiEnabled = true;
  bool digitalPaymentsEnabled = false;

  // Transaction rules
  final TextEditingController tipPercentageController = TextEditingController(
    text: '15',
  );

  // Refund settings
  bool quickRefundsEnabled = true;
  final TextEditingController dailyRefundLimitController =
      TextEditingController(text: '5000');

  // Payment gateway
  String? selectedGateway;
  final List<String> paymentGateways = [
    'Razorpay',
    'PayU',
    'Stripe',
    'Square',
    'PayPal',
    'PhonePe',
    'Google Pay',
  ];

  @override
  void dispose() {
    tipPercentageController.dispose();
    dailyRefundLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Accepted Payment Types Section
          sectionCard(
            theme: theme,
            title: 'Accepted Payment Types',
            subtitle: 'Enable the payment methods your customers can use',
            child: Column(
              children: [
                _buildPaymentMethodToggle(
                  theme: theme,
                  title: 'Cash',
                  description: 'Accept physical currency payments',
                  value: cashEnabled,
                  onChanged: (value) => setState(() => cashEnabled = value!),
                ),
                const SizedBox(height: 12),
                _buildPaymentMethodToggle(
                  theme: theme,
                  title: 'Credit/Debit Card',
                  description: 'Visa, Mastercard, Amex, and more',
                  value: cardEnabled,
                  onChanged: (value) => setState(() => cardEnabled = value!),
                ),
                const SizedBox(height: 12),
                _buildPaymentMethodToggle(
                  theme: theme,
                  title: 'UPI/Digital Payments',
                  description: 'QR codes and instant transfers',
                  value: upiEnabled,
                  onChanged: (value) => setState(() => upiEnabled = value!),
                ),
                const SizedBox(height: 12),
                _buildPaymentMethodToggle(
                  theme: theme,
                  title: 'Digital Wallets',
                  description: 'Paytm, PhonePe, Google Pay, and more',
                  value: digitalPaymentsEnabled,
                  onChanged: (value) =>
                      setState(() => digitalPaymentsEnabled = value!),
                ),
              ],
            ),
          ),

          // Transaction Rules Section
          sectionCard(
            theme: theme,
            title: 'Transaction Rules',
            subtitle: 'Fine-tune how payments are processed',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                settingsTextField(
                  context,
                  theme,
                  controller: tipPercentageController,
                  hint: 'Default Tip Percentage',
                ),
              ],
            ),
          ),

          // Refund Settings Section
          sectionCard(
            theme: theme,
            title: 'Refund Settings',
            subtitle: 'Set guidelines for handling refunds and cancellations',
            child: Column(
              children: [
                _buildRefundToggle(
                  theme: theme,
                  title: 'Enable Quick Refunds',
                  description: 'Allow managers to process refunds instantly',
                  value: quickRefundsEnabled,
                  onChanged: (value) =>
                      setState(() => quickRefundsEnabled = value!),
                ),
                const SizedBox(height: 16),
                settingsTextField(
                  context,
                  theme,
                  controller: dailyRefundLimitController,
                  hint: 'Daily Refund Limit',
                ),
                const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Maximum refund amount per day without admin approval", style: TextStyle(fontSize: 12, color: theme.subtitleColor),),
              )
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Payment Gateway Section
          sectionCard(
            theme: theme,
            title: 'Payment Gateway',
            subtitle: 'Connect your payment processor',
            child: settingsDropdownField(
              theme,
              value: selectedGateway,
              onChanged: (value) => setState(() => selectedGateway = value),
              items: paymentGateways,
              hint: 'Select Gateway',
            ),
          ),

          SizedBox(height: 12),
          // Save Changes Button
          Align(alignment: Alignment.centerRight, child: SettingBtn()),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodToggle({
    required ThemeProvider theme,
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: theme.textColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: TextStyle(fontSize: 14, color: theme.subtitleColor),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF00BA28),
          activeTrackColor: theme.isDarkMode
              ? const Color(0xFF2D2D2D)
              : const Color(0xFFE0E0E0),
          inactiveThumbColor: theme.isDarkMode
              ? const Color(0xFF636363)
              : const Color(0xFF636363),
          inactiveTrackColor: theme.isDarkMode
              ? const Color(0xFF2D2D2D)
              : const Color(0xFFE0E0E0),
        ),
      ],
    );
  }

  Widget _buildRefundToggle({
    required ThemeProvider theme,
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: theme.textColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: TextStyle(fontSize: 14, color: theme.subtitleColor),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF00BA28),
          activeTrackColor: theme.isDarkMode
              ? const Color(0xFF2D2D2D)
              : const Color(0xFFE0E0E0),
          inactiveThumbColor: theme.isDarkMode
              ? const Color(0xFF636363)
              : const Color(0xFF636363),
          inactiveTrackColor: theme.isDarkMode
              ? const Color(0xFF2D2D2D)
              : const Color(0xFFE0E0E0),
        ),
      ],
    );
  }
}
