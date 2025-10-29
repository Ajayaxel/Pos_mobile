import 'package:flutter/material.dart';
import 'package:pos/components/settingconst/btn.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

import 'settings_widgets.dart';

class GeneralSettingsPage extends StatefulWidget {
  const GeneralSettingsPage({super.key});

  @override
  State<GeneralSettingsPage> createState() => _GeneralSettingsPageState();
}

class _GeneralSettingsPageState extends State<GeneralSettingsPage> {
  final TextEditingController businessNameCtrl = TextEditingController();
  final TextEditingController addressCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();

  String currency = 'USD';
  String language = 'English';
  String dateFormat = 'dd/mm/yyyy';
  String timeFormat = '12 hours';
  String timeZone = 'ET';

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Business Information
        sectionCard(
          theme: theme,
          title: 'Business Information',
          subtitle: 'Your core business details that appear across the system',
          child: Column(
            children: [
              settingsTextField(
                context,
                theme,
                controller: businessNameCtrl,
                hint: 'Business Name',
              ),
              const SizedBox(height: 12),
              settingsTextField(
                context,
                theme,
                controller: addressCtrl,
                hint: 'Address',
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: settingsTextField(
                      context,
                      theme,
                      controller: phoneCtrl,
                      hint: 'Phone',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: settingsTextField(
                      context,
                      theme,
                      controller: emailCtrl,
                      hint: 'Email',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Regional Settings
        sectionCard(
          theme: theme,
          title: 'Regional Settings',
          subtitle:
              'Customize how your POS displays information for your location',
          child: Row(
            children: [
              Expanded(
                child: settingsDropdownField(
                  theme,
                  value: currency,
                  onChanged: (v) => setState(() => currency = v!),
                  items: const ['USD', 'EUR', 'GBP', 'INR'],
                  hint: 'Currency (USD)',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: settingsDropdownField(
                  theme,
                  value: language,
                  onChanged: (v) => setState(() => language = v!),
                  items: const ['English', 'Spanish', 'French'],
                  hint: 'Language (English)',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        // Theme Settings
        sectionCard(
          theme: theme,
          title: 'Theme Settings',
          subtitle: 'Choose your preferred appearance mode',
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.isDarkMode ? const Color(0xFF2A2A2A) : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(8),
                    border: theme.isDarkMode ? null : Border.all(
                      color: theme.borderColor,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        theme.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                        color: theme.iconColor,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        theme.isDarkMode ? 'Dark Mode' : 'Light Mode',
                        style: TextStyle(
                          color: theme.textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Switch(
                        value: theme.isDarkMode,
                        onChanged: (value) {
                          theme.toggleTheme();
                        },
                        activeColor: const Color(0xffE12601),
                        activeTrackColor: const Color(0xffE12601).withOpacity(0.3),
                        inactiveThumbColor: theme.iconColor,
                        inactiveTrackColor: theme.borderColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 2),
        // Date & Time Format
        sectionCard(
          theme: theme,
          title: 'Date & Time Format',
          subtitle: 'Choose how dates and times appear in your system',
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: settingsDropdownField(
                      theme,
                      value: dateFormat,
                      onChanged: (v) => setState(() => dateFormat = v!),
                      items: const ['dd/mm/yyyy', 'mm/dd/yyyy', 'yyyy-mm-dd'],
                      hint: 'Date Format (dd/mm/yyyy)',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: settingsDropdownField(
                      theme,
                      value: timeFormat,
                      onChanged: (v) => setState(() => timeFormat = v!),
                      items: const ['12 hours', '24 hours'],
                      hint: 'Time Format (12 hours)',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              settingsDropdownField(
                theme,
                value: timeZone,
                onChanged: (v) => setState(() => timeZone = v!),
                items: const ['ET', 'CT', 'MT', 'PT', 'GMT', 'CET', 'IST'],
                hint: 'Time Zone (ET)',
              ),
              const SizedBox(height: 40),
              Align(
                alignment: Alignment.centerRight,
                child: SettingBtn(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


