import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Widgets/Calender_widgets/month_widgets.dart';
import '../Widgets/Calender_widgets/period_flow_row.dart';

class EditPeriodScreen extends StatefulWidget {
  const EditPeriodScreen({super.key});

  @override
  State<EditPeriodScreen> createState() => _EditPeriodScreenState();
}

class _EditPeriodScreenState extends State<EditPeriodScreen> {
  Set<DateTime> selectedDates = {};
  Map<DateTime, String> periodFlow = {};
  final List<String> _selectedDays = [];

  // ✅ Weekdays list
  final List<String> _weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQueryData.fromWindow(WidgetsBinding.instance.window).size.width;
    final bool isTablet = screenWidth > 600;
    return Scaffold(
      backgroundColor: const Color(0xFFF8C8DC).withOpacity(.5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8C8DC).withOpacity(.5),
        elevation: 0,
        centerTitle: true,
        leading: Icon(Icons.close, color: Colors.black, size: 28.sp),
        title: Text(
          "Edit Period",
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w600, fontSize: 18.sp),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon:
            Icon(Icons.calendar_today_outlined, color: Colors.black, size: 28.sp),
          )
        ],
      ),
      body: Column(
        children: [
          // Calendar
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding:  EdgeInsets.only(top: 10.h),
                child: MonthWidget(
                  selectedDates: selectedDates,
                  periodFlow: periodFlow,
                  onDateSelected: (date) {
                    setState(() {
                      if (selectedDates.contains(date)) {
                        selectedDates.remove(date);
                        periodFlow.remove(date);
                      } else {
                        selectedDates.add(date);
                      }
                    });
                  },
                ),
              ),
            ),
          ),

          // Period Flow Selector
          if (selectedDates.isNotEmpty) ...[
            SizedBox(height: 16.h),

            Padding(
              padding:  EdgeInsets.only(bottom: 0.h),
              child: PeriodFlowRow(
                date: selectedDates.last,
                periodFlow: periodFlow,
                onFlowSelected: (flow) {
                  setState(() {
                    periodFlow[selectedDates.last] = flow;
                  });
                },
              ),
            ),
            SizedBox(height: 16.h),
          ],

          ////hair wash schedule
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 18.h),
            child:  Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.pink, width: 1.5.w),
              ),
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Hair Wash Schedule",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: isTablet ? 24.sp : 16.sp,
                        ),
                      ),
                      Icon(Icons.spa, color: Colors.pink, size: isTablet ? 32.sp : 20.sp),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      for (var day in _weekDays)
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_selectedDays.contains(day)) {
                                  _selectedDays.remove(day);
                                } else {
                                  _selectedDays.add(day);
                                }
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 3.w),
                              padding: EdgeInsets.symmetric(vertical: 8.h),
                              decoration: BoxDecoration(
                                color: _selectedDays.contains(day)
                                    ? Colors.pinkAccent.withOpacity(0.9)
                                    : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(10.r),
                                border: Border.all(
                                  color: _selectedDays.contains(day)
                                      ? Colors.pink
                                      : Colors.transparent,
                                  width: 1.2.w,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  day,
                                  style: TextStyle(
                                    color: _selectedDays.contains(day)
                                        ? Colors.white
                                        : Colors.black87,
                                    fontWeight: FontWeight.w600,
                                    fontSize: isTablet ? 20.sp : 14.sp,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Center(
                    child: Text(
                      _selectedDays.isEmpty
                          ? "Select your wash days"
                          : "Wash Days: ${_selectedDays.join(", ")}",
                      style: TextStyle(
                        fontSize: isTablet ? 18.sp : 12.sp,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(padding: EdgeInsets.only(bottom: 16.h),),
          // Save Button
          Padding(
            padding: EdgeInsets.only(bottom: 65.h),
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: Colors.pinkAccent)),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF8C8DC),
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r)),
                ),
                onPressed: () {
                  print("Selected Dates: $selectedDates");
                  print("Period Flow: $periodFlow");
                },
                child: Text(
                  "Save",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.pinkAccent),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}













