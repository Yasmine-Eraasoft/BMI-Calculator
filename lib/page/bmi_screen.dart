import 'package:bmi_calculator_app/core/colors.dart';
import 'package:bmi_calculator_app/page/result_screen.dart';
import 'package:bmi_calculator_app/widgets/gender_card.dart';
import 'package:bmi_calculator_app/widgets/main_button.dart';
import 'package:bmi_calculator_app/widgets/weight_age_card.dart';
import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  int height = 180;
  int weight = 60;
  int age = 25;
  bool isMale = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI Calculator')),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          spacing: 20,
          children: [
            // Male and Female selection buttons
            MaleFemale(),
            // Height input field
            heightUi(),
            // Weight and age input field
            WeightAge(),
            // Calculate button
            MainButton(
              onTap: () {
                double result = weight / ((height / 100) * (height / 100));
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(bmiResult: result),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Expanded heightUi() {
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
              'Height',
              style: TextStyle(color: AppColors.textColor, fontSize: 20),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  height.toString(),
                  style: TextStyle(color: AppColors.textColor, fontSize: 44),
                ),
                Text(
                  'cm',
                  style: TextStyle(
                    color: AppColors.inactiveColor,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            Slider(
              value: height.toDouble(),
              onChanged: (value) {
                setState(() {
                  height = value.toInt();
                });
              },
              min: 120,
              max: 220,
              activeColor: AppColors.accentColor,
              inactiveColor: AppColors.inactiveColor,
            ),
          ],
        ),
      ),
    );
  }

  Expanded MaleFemale() {
    return Expanded(
      child: Row(
        spacing: 20,
        children: [
          GenderCard(
            title: 'Male',
            icon: Icons.male,
            color: isMale ? AppColors.accentColor : AppColors.activeColor,
            onTap: () {
              setState(() {
                isMale = true;
              });
            },
          ),
          GenderCard(
            title: "Female",
            icon: Icons.female,
            color: !isMale ? AppColors.accentColor : AppColors.activeColor,
            onTap: () {
              setState(() {
                isMale = false;
              });
            },
          ),
        ],
      ),
    );
  }

  Expanded WeightAge() {
    return Expanded(
      child: Row(
        spacing: 20,
        children: [
          WeightAgeCard(
            title: 'Weight',
            value: weight,
            onAdd: () {
              setState(() {
                weight++;
              });
            },
            onRemove: () {
              setState(() {
                if (weight > 5) weight--;
              });
            },
          ),
          WeightAgeCard(
            title: 'Age',
            value: age,
            onAdd: () {
              setState(() {
                age++;
              });
            },
            onRemove: () {
              setState(() {
                if (age > 3) age--;
              });
            },
          ),
        ],
      ),
    );
  }
}
