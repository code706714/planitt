import 'package:flutter/material.dart';
import 'package:planit/core/utils/colors.dart';

class divider extends StatelessWidget {
  const divider({super.key});

  @override
  Widget build(BuildContext context) {
    return   Row(
  children: [
    Expanded(
      child: Container(
        height: 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
            colors: [
              AppColors.darkColor,
              AppColors.greyColor,
              Colors.grey.withOpacity(0.0),
            ],
          ),
        ),
      ),
    ),

    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(
        "Or continue with",
        style: TextStyle(
          fontSize: 14,
          color: AppColors.darkColor,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    Expanded(
      child: Container(
        height: 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
           begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              AppColors.darkColor,
              AppColors.greyColor,
              Colors.grey.withOpacity(0.0),
            ],
          ),
        ),
      ),
    ),
  ],
);
  }
}