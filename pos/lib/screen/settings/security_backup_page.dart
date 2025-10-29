import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class SecurityBackupPage extends StatelessWidget {
  const SecurityBackupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Security & Backup',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: theme.textColor,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Set security policies and backup schedules.',
          style: TextStyle(color: theme.subtitleColor),
        ),
      ],
    );
  }
}


