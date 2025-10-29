import 'package:flutter/material.dart';
import 'package:pos/components/settingconst/btn.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class IntegrationsDevicesPage extends StatelessWidget {
  const IntegrationsDevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Connected Devices Section
          _buildConnectedDevicesSection(theme),
          const SizedBox(height: 25),

          // Third-Party Integrations Section
          _buildThirdPartyIntegrationsSection(theme),
          const SizedBox(height: 25),

          // Save Changes Button
          Align(alignment: Alignment.centerRight, child: SettingBtn()),
        ],
      ),
    );
  }

  Widget _buildConnectedDevicesSection(ThemeProvider theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Connected Devices',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Manage your printers, scanners, and kitchen display systems',
                  style: TextStyle(fontSize: 14, color: theme.subtitleColor),
                ),
              ],
            ),
            _buildAddDevicesButton(theme),
          ],
        ),
        const SizedBox(height: 24),

        // Device List
        _buildDeviceCard(
          theme,
          icon: Icons.print,
          deviceName: 'Kitchen Printer A',
          deviceDetails: 'Thermal Printer • Main Kitchen',
          isConnected: true,
        ),
        const SizedBox(height: 16),
        const Divider(color: Color(0xff636363), height: 1),
        const SizedBox(height: 16),
        _buildDeviceCard(
          theme,
          icon: Icons.print,
          deviceName: 'Receipt Printer B',
          deviceDetails: 'Thermal Printer • Front Counter',
          isConnected: true,
        ),
        const SizedBox(height: 16),
        const Divider(color: Color(0xff636363), height: 1),
        const SizedBox(height: 16),
        _buildDeviceCard(
          theme,
          icon: Icons.desktop_windows,
          deviceName: 'KDS Display 1',
          deviceDetails: 'Kitchen Display System • Main Kitchen',
          isConnected: true,
        ),
        const SizedBox(height: 16),
        const Divider(color: Color(0xff636363), height: 1),
        const SizedBox(height: 16),
        _buildDeviceCard(
          theme,
          icon: Icons.qr_code_scanner,
          deviceName: 'Scanner 001',
          deviceDetails: 'Barcode Scanner • Front Counter',
          isConnected: true,
        ),
      ],
    );
  }

  Widget _buildThirdPartyIntegrationsSection(ThemeProvider theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Third-Party Integrations',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: theme.textColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Connect with external services and platforms',
          style: TextStyle(fontSize: 14, color: theme.subtitleColor),
        ),
        const SizedBox(height: 18),

        // Integration Categories
        _buildIntegrationCard(
          theme,
          title: 'Accounting Software',
          description: 'QuickBooks, Xero, FreshBooks',
        ),
        const SizedBox(height: 16),
        _buildIntegrationCard(
          theme,
          title: 'Delivery Services',
          description: 'Uber Eats, DoorDash, Grubhub',
        ),
        const SizedBox(height: 16),
        _buildIntegrationCard(
          theme,
          title: 'Inventory Management',
          description: 'Stock tracking and ordering systems',
        ),
      ],
    );
  }

  Widget _buildDeviceCard(
    ThemeProvider theme, {
    required IconData icon,
    required String deviceName,
    required String deviceDetails,
    required bool isConnected,
  }) {
    return SizedBox(
      child: Row(
        children: [
          // Device Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(icon, color: theme.textColor, size: 24),
          ),
          const SizedBox(width: 16),

          // Device Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  deviceName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  deviceDetails,
                  style: TextStyle(fontSize: 14, color: theme.subtitleColor),
                ),
              ],
            ),
          ),

          // Action Buttons
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF00BA28),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Connected',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: theme.isDarkMode ? Color(0xff2D2D2D) : Color(0xffF6F6F6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child:  Text(
                  'Test Connection',
                  style: TextStyle(
                    color: theme.textColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIntegrationCard(
    ThemeProvider theme, {
    required String title,
    required String description,
  }) {
    return SizedBox(
   
      
      child: Row(
        children: [
          // Integration Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 14, color: theme.subtitleColor),
                ),
              ],
            ),
          ),

          // Connect Button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
            color: theme.isDarkMode ? Color(0xff2D2D2D) : Color(0xffF6F6F6),
              borderRadius: BorderRadius.circular(6),
            ),
            child:  Text(
              'Connect',
              style: TextStyle(
                color: theme.textColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddDevicesButton(ThemeProvider theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffE12601), width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.add, color: Color(0xffE12601), size: 18),
          SizedBox(width: 6),
          Text(
            'Add Devices',
            style: TextStyle(
              color: Color(0xffE12601),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
