import 'package:bmi_calculator_app/core/colors.dart';
import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  const MainButton({super.key, required this.onTap});
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: AppColors.accentColor,
        ),
        onPressed: onTap,
        child: Text(
          'Calculate BMI',
          style: TextStyle(color: AppColors.textColor, fontSize: 18),
        ),
      ),
    );
  }
}
