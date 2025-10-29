import 'package:flutter/material.dart';

class SettingBtn extends StatelessWidget {
  const SettingBtn({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen height
    double screenHeight = MediaQuery.of(context).size.height;

    // Responsive height: reduce for small devices
    double buttonHeight = screenHeight < 700 ? 40 : 47;

    return SizedBox(
      width: 232,
      height: buttonHeight,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xffE12601),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: () {},
        child: const Text(
          "Save Changes",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
