import 'package:bmi_calculator_app/core/colors.dart';
import 'package:flutter/material.dart';

class WeightAgeCard extends StatelessWidget {
  final String title;
  final int value;
  final Function() onAdd;
  final Function() onRemove;

  WeightAgeCard({
    super.key,
    required this.title,
    required this.value,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.activeColor,
          borderRadius: BorderRadius.circular(10),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(color: AppColors.textColor, fontSize: 20),
            ),
            SizedBox(height: 10),
            Text(
              value.toString(),
              style: TextStyle(color: AppColors.textColor, fontSize: 44),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.inactiveColor,
                    foregroundColor: AppColors.textColor,
                  ),
                  icon: Icon(Icons.remove),
                  onPressed: onRemove,
                ),
                IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.inactiveColor,
                    foregroundColor: AppColors.textColor,
                  ),
                  icon: Icon(Icons.add, color: AppColors.textColor),
                  onPressed: onAdd,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
