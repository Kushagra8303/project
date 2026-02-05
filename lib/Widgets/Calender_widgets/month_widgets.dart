import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MonthWidget extends StatefulWidget {
  final Set<DateTime> selectedDates;
  final Map<DateTime, String> periodFlow;
  final Function(DateTime) onDateSelected;

  const MonthWidget({
    super.key,
    required this.selectedDates,
    required this.periodFlow,
    required this.onDateSelected,
  });

  @override
  State<MonthWidget> createState() => _MonthWidgetState();
}

class _MonthWidgetState extends State<MonthWidget> {

  DateTime displayedMonth = DateTime.now();
  final DateTime today = DateTime.now();

  void _previousMonth() {
    setState(() {
      displayedMonth = DateTime(displayedMonth.year, displayedMonth.month - 1, 1);
    });
  }

  void _nextMonth() {
    if (!(displayedMonth.year == today.year && displayedMonth.month == today.month)) {
      setState(() {
        displayedMonth = DateTime(displayedMonth.year, displayedMonth.month + 1, 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    int daysInMonth = DateTime(displayedMonth.year, displayedMonth.month + 1, 0).day;
    String monthName = DateFormat.MMMM().format(displayedMonth);

    final screenWidth = MediaQueryData.fromWindow(WidgetsBinding.instance.window).size.width;
    final bool isTablet = screenWidth > 600;

    return Column(
      children: [
        // Month Header with arrows
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: _previousMonth,
                child: Icon(Icons.arrow_left, size: 32.sp, color: Colors.black),
              ),
              Text(
                "$monthName ${displayedMonth.year}",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 28.sp,
                    color: Colors.black),
              ),
              GestureDetector(
                onTap: _nextMonth,
                child: Icon(
                  Icons.arrow_right,
                  size: 32.sp,
                  color: (displayedMonth.year == today.year &&
                      displayedMonth.month == today.month)
                      ? Colors.grey // disabled color
                      : Colors.black,
                ),
              ),
            ],
          ),
        ),

        // Weekday labels
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
                .map((d) => Expanded(
              child: Center(
                child: Text(
                  d,
                  style: TextStyle(
                      fontSize: 12.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ))
                .toList(),
          ),
        ),

        // Calendar Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          itemCount: daysInMonth,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
          itemBuilder: (context, index) {
            int day = index + 1;
            DateTime date = DateTime(displayedMonth.year, displayedMonth.month, day);

            bool isFuture = date.isAfter(today);
            bool isSelected = widget.selectedDates.contains(date);
            bool isToday = date.year == today.year &&
                date.month == today.month &&
                date.day == today.day;

            Color? flowColor = widget.periodFlow[date] == "Light"
                ? Colors.green
                : widget.periodFlow[date] == "Medium"
                ? Colors.orange
                : widget.periodFlow[date] == "Heavy"
                ? Colors.red
                : null;

            Color backgroundColor = flowColor ??
                (isSelected
                    ? Colors.pinkAccent.shade200
                    : isToday
                    ? Colors.blue.shade100 // Highlight current date
                    : Colors.white.withOpacity(.6));

            Color textColor = flowColor != null
                ? Colors.white
                : isToday
                ? Colors.black
                : isFuture
                ? Colors.grey.shade300
                : (isSelected ? Colors.white : Colors.black);

            return GestureDetector(
              onTap: isFuture ? null : () => widget.onDateSelected(date),
              child: Container(
                alignment: Alignment.center,
                margin: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isFuture ? Colors.grey.shade200 : Colors.pinkAccent,
                    width: isSelected ? 0 : 1,
                  ),
                ),
                child: Text(
                  "$day",
                  style: TextStyle(
                    color: textColor,
                    fontWeight: isSelected || flowColor != null ? FontWeight.bold : FontWeight.normal,
                    fontSize:isTablet?20.sp: 14.sp,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}



























// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class MonthWidget extends StatelessWidget {
//   final DateTime monthDate;
//   final Set<DateTime> selectedDates;
//   final Map<DateTime, String> periodFlow;
//   final Function(DateTime) onDateSelected;
//
//   const MonthWidget({
//     super.key,
//     required this.monthDate,
//     required this.selectedDates,
//     required this.periodFlow,
//     required this.onDateSelected,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     int daysInMonth = DateTime(monthDate.year, monthDate.month + 1, 0).day;
//     String monthName = DateFormat.MMMM().format(monthDate);
//
//     return Column(
//       children: [
//         Padding(
//           padding: EdgeInsets.symmetric(vertical: 8.h),
//           child: Text(
//             "$monthName ${monthDate.year}",
//             style: TextStyle(
//                 fontWeight: FontWeight.bold, fontSize: 16.sp, color: Colors.black),
//           ),
//         ),
//         GridView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           padding: EdgeInsets.symmetric(horizontal: 12.w),
//           itemCount: daysInMonth,
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 7),
//           itemBuilder: (context, index) {
//             int day = index + 1;
//             DateTime date = DateTime(monthDate.year, monthDate.month, day);
//
//             bool isFuture = date.isAfter(DateTime.now());
//             bool isSelected = selectedDates.contains(date);
//             Color? flowColor = periodFlow[date] == "Light"
//                 ? Colors.green
//                 : periodFlow[date] == "Medium"
//                 ? Colors.orange
//                 : periodFlow[date] == "Heavy"
//                 ? Colors.red
//                 : null;
//
//             return GestureDetector(
//               onTap: isFuture ? null : () => onDateSelected(date),
//               child: Container(
//                 alignment: Alignment.center,
//                 margin: EdgeInsets.all(4.w),
//                 decoration: BoxDecoration(
//                   color: flowColor ??
//                       (isSelected ? Colors.pinkAccent : Colors.white.withOpacity(.6)),
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: isFuture ? Colors.grey.shade200 : Colors.pinkAccent,
//                     width: isSelected ? 0 : 1,
//                   ),
//                 ),
//                 child: Text(
//                   "$day",
//                   style: TextStyle(
//                     color: flowColor != null
//                         ? Colors.white
//                         : (isFuture
//                         ? Colors.grey.shade300
//                         : (isSelected ? Colors.white : Colors.black)),
//                     fontWeight:
//                     isSelected || flowColor != null ? FontWeight.bold : FontWeight.normal,
//                     fontSize: 14.sp,
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }
