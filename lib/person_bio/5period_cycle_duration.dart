import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

////////////////////5/7
class PeriodDurationScreen extends StatefulWidget {
  final VoidCallback onContinue;
  const PeriodDurationScreen({super.key, required this.onContinue});

  @override
  State<PeriodDurationScreen> createState() => _PeriodDurationScreenState();
}

class _PeriodDurationScreenState extends State<PeriodDurationScreen> {
  int _selectedDays = 4; // Default selected value

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8), // Light gray background
      body: Column(
        children: [
          // App Bar Area (Placeholder for status bar and back button)

          SizedBox(height: 30.h),
          // Question
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              'How long does your period usually last?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          SizedBox(height: 50.h),
          // Days selection
          Expanded(
            child: ListView.builder(
              itemCount: 7, // From 1 to 7 days
              physics: const NeverScrollableScrollPhysics(), // Disable scrolling
              itemBuilder: (context, index) {
                final day = index + 1;
                final isSelected = day == _selectedDays;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDays = day;
                    });
                  },
                  child: Container(
                    height: 50.h, // Height for each day item
                    alignment: Alignment.center,
                    margin: EdgeInsets.symmetric(vertical: 5.h),
                    decoration: isSelected
                        ? const BoxDecoration(
                      border: Border(
                        top: BorderSide(
                            color: Color(0xFFFC5185), width: 1.5),
                        bottom: BorderSide(
                            color: Color(0xFFFC5185), width: 1.5),
                      ),
                    )
                        : null,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          day.toString(),
                          style: TextStyle(
                            fontSize: isSelected ? 34.sp : 30.sp,
                            fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                            color: isSelected
                                ? const Color(0xFFFC5185)
                                : Colors.black54,
                          ),
                        ),
                        if (isSelected)
                          Padding(
                            padding: EdgeInsets.only(left: 8.w),
                            child: Text(
                              'days',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.normal,
                                color: const Color(0xFFFC5185),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Continue Button
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child:SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF7AA7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                ),
                onPressed: (){widget.onContinue();},
                child:  Text("Continue", style: TextStyle(fontSize: 18.sp,color: Colors.white,fontWeight:FontWeight.bold)),
              ),
            )
            // ElevatedButton(
            //   onPressed: () {
            //     // Handle continue action
            //     widget.onContinue();
            //
            //     print('Selected period duration: $_selectedDays days');
            //   },
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: const Color(0xFFFF7AA7), // Pink color
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(30.r),
            //     ),
            //     padding: EdgeInsets.symmetric(vertical: 18.h),
            //     minimumSize: Size(double.infinity, 50.h), // Full width
            //   ),
            //   child: Text(
            //     'Continue',
            //     style: TextStyle(
            //       fontSize: 18.sp,
            //       fontWeight: FontWeight.bold,
            //       color: Colors.white,
            //     ),
            //   ),
            // ),
          ),
        ],
      ),
    );
  }
}