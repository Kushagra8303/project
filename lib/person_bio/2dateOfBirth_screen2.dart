import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custuom_Picker.dart';

class BirthdayStep extends StatefulWidget {
  final VoidCallback onContinue;
  const BirthdayStep({super.key, required this.onContinue});

  @override
  State<BirthdayStep> createState() => _BirthdayStepState();
}

class _BirthdayStepState extends State<BirthdayStep> {
  int selectedMonth = 12;
  int selectedDay = 25;
  int selectedYear = 1995;

  final List<int> months = List.generate(12, (index) => index + 1);
  final List<int> days = List.generate(31, (index) => index + 1);
  final List<int> years = List.generate(30, (index) => 1990 + index);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30.h),
        Text(
          "When is your birthday?",
          style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 40.h),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CustomPicker(
                title: "Month",
                items: months,
                selectedValue: selectedMonth,
                onSelected: (val) => setState(() => selectedMonth = val),
              ),
              CustomPicker(
                title: "Day",
                items: days,
                selectedValue: selectedDay,
                onSelected: (val) => setState(() => selectedDay = val),
              ),
              CustomPicker(
                title: "Year",
                items: years,
                selectedValue: selectedYear,
                onSelected: (val) => setState(() => selectedYear = val),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(10.w),
          child:  SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF7AA7),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              onPressed: widget.onContinue,
              child:  Text("Continue", style: TextStyle(fontSize: 18.sp,color: Colors.white,fontWeight:FontWeight.bold)),
            ),
          ),

        ),
      ],
    );
  }
}







