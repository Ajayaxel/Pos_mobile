import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:pos/screen/settings/general_settings_page.dart';
import 'package:pos/screen/settings/billing_receipt_page.dart';
import 'package:pos/screen/settings/user_role_management_page.dart';
import 'package:pos/screen/settings/payment_settings_page.dart';
import 'package:pos/screen/settings/table_room_configuration_page.dart';
import 'package:pos/screen/settings/integrations_devices_page.dart';
import 'package:pos/screen/settings/security_backup_page.dart';
import 'package:pos/screen/settings/online_ordering_delivery_page.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int selectedMenuIndex = 0; // 0 => General Settings

  static const List<String> menuItems = [
    'General Settings',
    'Billing & Receipt',
    'User & Role Management',
    'Payment Settings',
    'Table & Room Configuration',
    'Integrations & Devices',
    'Security & Backup',
    'Online Ordering & Delivery',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 900;

        final double horizontalPad = isWide ? 24 : 16;
        final double verticalPad = isWide ? 16 : 12;
        final EdgeInsets pagePadding = EdgeInsets.symmetric(
          horizontal: horizontalPad,
          vertical: verticalPad,
        );

        final Widget menu = _SettingsMenu(
          items: menuItems,
          selectedIndex: selectedMenuIndex,
          onSelect: (i) => setState(() => selectedMenuIndex = i),
        );

        final Widget content = SingleChildScrollView(
          padding: pagePadding,
          child: _buildSelectedPage(),
        );

        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 270,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: horizontalPad,
                    right: 8, // reduced right-side padding for menu column
                    top: verticalPad,
                    bottom: verticalPad,
                  ),
                  child: menu,
                ),
              ),
              Expanded(
                child: Container(color: theme.backgroundColor, child: content),
              ),
            ],
          );
        }

        // Mobile: stack menu on top, content below
        return ListView(
          children: [
            Padding(padding: pagePadding, child: menu),
            Container(color: theme.backgroundColor, child: content),
          ],
        );
      },
    );
  }

  Widget _buildSelectedPage() {
    switch (selectedMenuIndex) {
      case 0:
        return const GeneralSettingsPage();
      case 1:
        return const BillingReceiptPage();
      case 2:
        return const UserRoleManagementPage();
      case 3:
        return const PaymentSettingsPage();
      case 4:
        return const TableRoomConfigurationPage();
      case 5:
        return const IntegrationsDevicesPage();
      case 6:
        return const SecurityBackupPage();
      case 7:
        return const OnlineOrderingDeliveryPage();
      default:
        return const SizedBox.shrink();
    }
  }
}

class _SettingsMenu extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _SettingsMenu({
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return Container(
      decoration: BoxDecoration(
        // color: theme.isDarkMode ? const Color(0xFF2D2D2D) : Color(0xffF6F6F6),
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(10),

      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 4),
          ...List.generate(items.length, (index) {
            final bool selected = index == selectedIndex;
            final Color backgroundColor = selected
                ? theme.isDarkMode ? const Color(0xFF2D2D2D) : Color(0xffF6F6F6)
                : theme.cardColor;
            final Color textColor = selected
                ? Theme.of(context).colorScheme.primary
                : theme.textColor;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => onSelect(index),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: selected 
                        ? Border.all(
                            color: Theme.of(context).colorScheme.primary,
                            width: 2,
                          )
                        : null,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    items[index], 
                    style: TextStyle(color: textColor),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
