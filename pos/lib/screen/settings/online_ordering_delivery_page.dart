import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class OnlineOrderingDeliveryPage extends StatelessWidget {
  const OnlineOrderingDeliveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Online Ordering & Delivery',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: theme.textColor,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Configure integrations with ordering and delivery platforms.',
          style: TextStyle(color: theme.subtitleColor),
        ),
      ],
    );
  }
}


