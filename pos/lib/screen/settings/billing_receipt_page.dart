import 'package:flutter/material.dart';
import 'package:pos/components/settingconst/btn.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

import 'settings_widgets.dart';

class BillingReceiptPage extends StatefulWidget {
  const BillingReceiptPage({super.key});

  @override
  State<BillingReceiptPage> createState() => _BillingReceiptPageState();
}

class _BillingReceiptPageState extends State<BillingReceiptPage> {
  String receiptTemplate = 'Classic';
  final TextEditingController logoCtrl = TextEditingController();
  bool autoPrint = true;

  String taxName = 'VAT';
  String taxRate = '10%';
  bool taxInclusive = false;

  String footerMessage = 'Thank you for your purchase!';

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Invoice Template
        sectionCard(
          theme: theme,
          title: 'Invoice Template',
          subtitle: 'Customize the look and feel of your receipts',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              settingsDropdownField(
                theme,
                value: receiptTemplate,
                onChanged: (v) => setState(() => receiptTemplate = v!),
                items: const ['Classic', 'Modern', 'Compact'],
                hint: 'Receipt Template',
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: settingsTextField(
                      context,
                      theme,
                      controller: logoCtrl,
                      hint: 'Business Logo',
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    height: 44,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.upload_rounded, size: 18),
                      label: const Text('Choose File'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.textColor,
                        side: BorderSide(color: theme.borderColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'PNG or JPG, max 2MB. Appears at the top of receipts.',
                style: TextStyle(fontSize: 12, color: theme.subtitleColor),
              ),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Auto-Print Receipts',
                          style: TextStyle(
                            color: theme.textColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Print automatically after each transaction',
                          style: TextStyle(color: theme.subtitleColor),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: autoPrint,
                    onChanged: (v) => setState(() => autoPrint = v),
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
              ),
            ],
          ),
        ),

        // Tax Configuration
        sectionCard(
          theme: theme,
          title: 'Tax Configuration',
          subtitle: 'Set up taxes that apply to your products and services',
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: settingsDropdownField(
                      theme,
                      value: taxName,
                      onChanged: (v) => setState(() => taxName = v!),
                      items: const ['VAT', 'GST', 'Sales Tax', 'Service Tax'],
                      hint: 'Tax Name',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: settingsDropdownField(
                      theme,
                      value: taxRate,
                      onChanged: (v) => setState(() => taxRate = v!),
                      items: const ['0%', '5%', '10%', '12%', '18%'],
                      hint: 'Tax Rate(%)',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tax Inclusive Pricing',
                          style: TextStyle(
                            color: theme.textColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Show prices with tax already included',
                          style: TextStyle(color: theme.subtitleColor),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: taxInclusive,
                    onChanged: (v) => setState(() => taxInclusive = v),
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
              ),
            ],
          ),
        ),

        // Receipt Footer
        sectionCard(
          theme: theme,
          title: 'Receipt Footer',
          subtitle: 'Add a personal touch to every receipt',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              settingsDropdownField(
                theme,
                value: footerMessage,
                onChanged: (v) => setState(() => footerMessage = v!),
                items: const [
                  'Thank you for your purchase!',
                  'Visit us again soon!',
                  'We appreciate your business.',
                ],
                hint: 'Thank You Message',
              ),
              const SizedBox(height: 8),
              Text(
                'This appears at the bottom of every receipt',
                style: TextStyle(fontSize: 12, color: theme.subtitleColor),
              ),
              const SizedBox(height: 28),
              Align(alignment: Alignment.centerRight, child: SettingBtn()),
            ],
          ),
        ),
      ],
    );
  }
}
