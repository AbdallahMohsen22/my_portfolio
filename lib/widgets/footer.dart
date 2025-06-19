import 'package:flutter/material.dart';

import '../constants/colors.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      width: double.maxFinite,
      alignment: Alignment.center,
      child: const Text(
        "Made by Abdallah Mohsen with Flutter 3.32.4",
        style: TextStyle(
          fontWeight: FontWeight.w400,
          color: AppColors.whiteSecondary,
        ),
      ),
    );
  }
}
