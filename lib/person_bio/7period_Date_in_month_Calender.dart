import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BPeriodTrackerScreen extends StatefulWidget {
  final VoidCallback onContinue;
  const BPeriodTrackerScreen({super.key, required this.onContinue});

  @override
  State<BPeriodTrackerScreen> createState() => _BPeriodTrackerScreenState();
}

class _BPeriodTrackerScreenState extends State<BPeriodTrackerScreen> {
  Set<DateTime> selectedDates = {};

  final List<String> monthNames = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    DateTime currentMonth = DateTime(now.year, now.month);
    DateTime previousMonth = DateTime(now.year, now.month - 1);

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'When did your last period start?',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildCalendarMonth(previousMonth),
                    SizedBox(height: 20.h),
                    _buildCalendarMonth(currentMonth),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedDates.isNotEmpty ?Color(0xFFFF7AA7):Colors.grey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                ),
                onPressed: selectedDates.isNotEmpty ?(){
                 Navigator.pushNamed(context, "/loading");
                }:null,
                child:  Text("Continue", style: TextStyle(fontSize: 18.sp,color: Colors.white,fontWeight:FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarMonth(DateTime month) {
    final int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final List<String> weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final int firstDayWeekday = month.weekday % 7;

    List<Widget> dayWidgets = [];
    for (int i = 0; i < firstDayWeekday; i++) {
      dayWidgets.add(SizedBox(height: 40.h, width: 40.w));
    }

    DateTime today = DateTime.now();

    for (int i = 1; i <= daysInMonth; i++) {
      final currentDate = DateTime(month.year, month.month, i);
      final isSelected = selectedDates.contains(currentDate);
      final isFuture = currentDate.isAfter(today);

      dayWidgets.add(
        GestureDetector(
          onTap: isFuture
              ? null
              : () {
            setState(() {
              if (isSelected) {
                selectedDates.remove(currentDate);
              } else {
                selectedDates.add(currentDate);
              }
            });
          },
          child: Container(
            margin: EdgeInsets.all(4.w),
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: isSelected ? Colors.pink.withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: isSelected
                    ? Colors.pink
                    : isFuture
                    ? Colors.grey.withOpacity(0.1)
                    : Colors.grey.withOpacity(0.3),
                width: 1.w,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    i.toString(),
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: isFuture ? Colors.grey.withOpacity(0.3) : (isSelected ? Colors.pink : Colors.black),
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                if (isSelected)
                  Positioned(
                     bottom: 2.h,

                    right: 2.w,
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.pink,
                      size: 14.w,
                    ),
                  ),

              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${monthNames[month.month - 1]} ${month.year}",
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 15.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: weekdays
              .map(
                (day) => SizedBox(
              width: 40.w,
              child: Center(
                child: Text(
                  day,
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                ),
              ),
            ),
          )
              .toList(),
        ),
        SizedBox(height: 10.h),
        Wrap(
          spacing: 2.w,
          runSpacing: 2.h,
          children: dayWidgets,
        ),
      ],
    );
  }
}





















//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// ///////////////////////////////7/7
// class BPeriodTrackerScreen extends StatefulWidget {
//   final VoidCallback onContinue;
//   const BPeriodTrackerScreen({super.key,required this.onContinue });
//
//   @override
//   State<BPeriodTrackerScreen> createState() => _BPeriodTrackerScreenState();
// }
//
// class _BPeriodTrackerScreenState extends State<BPeriodTrackerScreen> {
//   // Example state for selected dates
//   Set<DateTime> selectedDates = {
//     DateTime(2023, 8, 16),
//     DateTime(2023, 8, 17),
//     DateTime(2023, 8, 18),
//     DateTime(2023, 8, 19),
//   };
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h), // Scaled padding
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 20.h),
//             Text(
//               'When did your last period start?',
//               style: TextStyle(
//                 fontSize: 24.sp, // Scaled font size
//                 fontWeight: FontWeight.bold,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 30.h),
//
//             // --- Calendar Section ---
//             _buildCalendarMonth('August', DateTime(2023, 8, 1), 31),
//             SizedBox(height: 20.h),
//             _buildCalendarMonth('September', DateTime(2023, 9, 1), 30),
//             // --- End Calendar Section ---
//
//             SizedBox(height: 50.h),
//             Center(
//               child: ElevatedButton(
//                 onPressed: () {
//                   // Handle finish action
//                   Navigator.pushNamed(context, '/loading');
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Color(0xFFFF7AA7),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30.r), // Scaled border radius
//                   ),
//                   padding: EdgeInsets.symmetric(horizontal: 100.w, vertical: 15.h), // Scaled padding
//                 ),
//                 child: Text(
//                   'Finish',
//                   style: TextStyle(fontSize: 18.sp, color: Colors.white), // Scaled font size
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildCalendarMonth(String monthName, DateTime firstDayOfMonth, int daysInMonth) {
//     final List<String> weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
//     final int firstDayWeekday = firstDayOfMonth.weekday % 7; // 0 for Sunday, 1 for Monday etc.
//
//     List<Widget> dayWidgets = [];
//
//     // Add empty cells for the leading blank days
//     for (int i = 0; i < firstDayWeekday; i++) {
//       dayWidgets.add(SizedBox(height: 40.h, width: 40.w)); // Empty placeholder
//     }
//
//     // Add day cells
//     for (int i = 1; i <= daysInMonth; i++) {
//       final currentDate = DateTime(firstDayOfMonth.year, firstDayOfMonth.month, i);
//       final isSelected = selectedDates.contains(currentDate);
//
//       dayWidgets.add(
//         GestureDetector(
//           onTap: () {
//             setState(() {
//               if (isSelected) {
//                 selectedDates.remove(currentDate);
//               } else {
//                 selectedDates.add(currentDate);
//               }
//             });
//           },
//           child: Container(
//             margin: EdgeInsets.all(4.w), // Scaled margin
//             width: 40.w, // Scaled width
//             height: 40.h, // Scaled height
//             decoration: BoxDecoration(
//               color: isSelected ? Colors.pink.withOpacity(0.1) : Colors.transparent,
//               borderRadius: BorderRadius.circular(8.r), // Scaled border radius
//               border: Border.all(
//                 color: isSelected ? Colors.pink : Colors.grey.withOpacity(0.3),
//                 width: 1.w, // Scaled border width
//               ),
//             ),
//             child: Center(
//               child: Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   Text(
//                     i.toString(),
//                     style: TextStyle(
//                       fontSize: 16.sp, // Scaled font size
//                       color: isSelected ? Colors.pink : Colors.black,
//                       fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                     ),
//                   ),
//                   if (isSelected)
//                     Positioned(
//                       bottom: 2.h, // Scaled position
//                       right: 2.w, // Scaled position
//                       child: Icon(
//                         Icons.check_circle,
//                         color: Colors.pink,
//                         size: 14.w, // Scaled icon size
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     }
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           monthName,
//           style: TextStyle(
//             fontSize: 20.sp,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//           ),
//         ),
//         SizedBox(height: 15.h),
//         // Weekday headers
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: weekdays.map((day) =>
//               SizedBox(
//                 width: 40.w,
//                 child: Center(
//                   child: Text(
//                     day,
//                     style: TextStyle(fontSize: 14.sp, color: Colors.grey),
//                   ),
//                 ),
//               )
//           ).toList(),
//         ),
//         SizedBox(height: 10.h),
//         // Days grid
//         Wrap(
//           spacing: 2.w, // Scaled spacing
//           runSpacing: 2.h, // Scaled run spacing
//           children: dayWidgets,
//         ),
//       ],
//     );
//   }
// }
//
