import 'package:flutter/material.dart';
import 'package:pos/theme/theme_provider.dart';

// Common section card used across settings pages
Widget sectionCard({
  required ThemeProvider theme,
  required String title,
  required String subtitle,
  required Widget child,
}) {
  return Container(
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
    padding: const EdgeInsets.only(top: 2,right: 12,left: 12,bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: theme.textColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: TextStyle(color: theme.subtitleColor)),
        const SizedBox(height: 16),
        child,
      ],
    ),
  );
}

Widget settingsTextField(
  BuildContext context,
  ThemeProvider theme, {
  required TextEditingController controller,
  required String hint,
}) {
  return SizedBox(
    height: 44,
    child: TextField(
      controller: controller,
      style: TextStyle(color: theme.textColor),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: theme.subtitleColor),
        filled: true,
        fillColor: theme.backgroundColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    ),
  );
}

Widget settingsDropdownField(
  ThemeProvider theme, {
  required String? value,
  required void Function(String?) onChanged,
  required List<String> items,
  required String hint,
}) {
  return SizedBox(
    height: 44,
    child: InputDecorator(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: theme.subtitleColor),
        filled: true,
        fillColor: theme.backgroundColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.borderColor),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items
              .map(
                (e) => DropdownMenuItem<String>(
                  value: e,
                  child: Text(e, style: TextStyle(color: theme.textColor)),
                ),
              )
              .toList(),
          onChanged: onChanged,
          icon: Icon(Icons.keyboard_arrow_down, color: theme.subtitleColor),
        ),
      ),
    ),
  );
}


