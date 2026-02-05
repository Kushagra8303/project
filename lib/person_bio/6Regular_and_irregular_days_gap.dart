import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CycleDurationScreen extends StatefulWidget {
  final VoidCallback onContinue;

  const CycleDurationScreen({super.key,required this.onContinue});

  @override
  State<CycleDurationScreen> createState() => _CycleDurationScreenState();
}

class _CycleDurationScreenState extends State<CycleDurationScreen> {
  bool isRegular = true;
  int startDay = 26;
  int endDay = 28;

  @override
  Widget build(BuildContext context) {
    // Initialize ScreenUtil for responsiveness
    ScreenUtil.init(
      context,
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              // Back arrow and progress

              // Question
              Text(
                "How long does your cycle usually last?",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30.h),
              // Toggle Regular / Irregular
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isRegular = true),
                      child: Container(
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: isRegular ? Colors.white : Colors.pink,
                          borderRadius: BorderRadius.circular(25.r),
                          border: Border.all(
                            color: isRegular ? Colors.grey : Colors.pink,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "Regular",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: isRegular ? Colors.black : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 15.w),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isRegular = false),
                      child: Container(
                        height: 50.h,
                        decoration: BoxDecoration(
                          color: isRegular ? Colors.white : Colors.pink,
                          borderRadius: BorderRadius.circular(25.r),
                          border: Border.all(
                            color: isRegular ? Colors.pink : Colors.pink,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "Irregular",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: isRegular ? Colors.pink : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              // Days selection
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Start day column
                    Expanded(
                      child: ListView.builder(
                        itemCount: 9,
                        itemBuilder: (context, index) {
                          int day = 23 + index;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                startDay = day;
                              });
                            },
                            child: Container(
                              height: 50.h,
                              alignment: Alignment.center,
                              child: Text(
                                "$day",
                                style: TextStyle(
                                  fontSize: startDay == day ? 24.sp : 18.sp,
                                  fontWeight: startDay == day ? FontWeight.bold : FontWeight.normal,
                                  color: startDay == day ? Colors.pink : Colors.grey,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    // End day column
                    Expanded(
                      child: ListView.builder(
                        itemCount: 9,
                        itemBuilder: (context, index) {
                          int day = 25 + index;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                endDay = day;
                              });
                            },
                            child: Container(
                              height: 50.h,
                              alignment: Alignment.center,
                              child: Text(
                                "$day",
                                style: TextStyle(
                                  fontSize: endDay == day ? 24.sp : 18.sp,
                                  fontWeight: endDay == day ? FontWeight.bold : FontWeight.normal,
                                  color: endDay == day ? Colors.pink : Colors.grey,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              // Display selected range
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "$startDay",
                    style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold, color: Colors.pink),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "-",
                    style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold, color: Colors.pink),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "$endDay",
                    style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold, color: Colors.pink),
                  ),
                  SizedBox(width: 5.w),
                  Text(
                    "days",
                    style: TextStyle(fontSize: 18.sp, color: Colors.grey),
                  ),
                ],
              ),
              SizedBox(height: 40.h),
              // Continue button
              SizedBox(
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
              ),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}
