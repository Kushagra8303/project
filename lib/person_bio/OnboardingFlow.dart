import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:she/person_bio/5period_cycle_duration.dart';
import 'package:she/person_bio/3weight_Screen.dart';
// import 'package:she/person_bio/Last_periodData.dart.';
import 'package:she/person_bio/7period_Date_in_month_Calender.dart';

import '2dateOfBirth_screen2.dart';
import '4height_screen.dart';
import '1name_screen1.dart';
import '6Regular_and_irregular_days_gap.dart';
import '8SettingUp_screen.dart';
// import 'cycle_tracker.dart';
// import '7period_Date_in_month_Calender.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int totalSteps = 7;

  void _nextPage() {
    if (_currentPage < totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  // void _nextPage() {
  //   if (_currentPage < totalSteps - 1) {
  //     _pageController.animateToPage(
  //       _currentPage + 1,
  //       duration: const Duration(milliseconds: 400),
  //       curve: Curves.easeInOut,
  //     );
  //   }
  // }




  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, __) => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Progress bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: _prevPage,
                    ),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (_currentPage + 1) / totalSteps,
                        backgroundColor: Colors.grey[300],
                        color: Colors.pink,
                        minHeight: 6.h,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      "${_currentPage + 1}/$totalSteps",
                      style: TextStyle(fontSize: 14.sp),
                    ),
                  ],
                ),
              ),

              // Pages
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  children: [
                    NameStep(onContinue: _nextPage),//1

                    BirthdayStep(onContinue: _nextPage),//2
                    WeightScreen(onContinue: _nextPage),//3
                    HeightScreen(onContinue: _nextPage),//4
                    PeriodDurationScreen(onContinue: _nextPage),//5
                    CycleDurationScreen(onContinue: _nextPage,),//6
                    // CycleTrackerScreen(onContinue: () {  },),//// single date
                    BPeriodTrackerScreen(onContinue: (){},),//7
                    LoadingScreen(),//8



                    // HeightScreen(onContinue: _nextPage)
                   // CycleTrackerScreen(onContinue: _nextPage),//6

                    // HeightScreen(onContinue: _nextPage)







                    // 👇 baaki steps yahan add karte jayenge
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


















// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:she/person_bio/3weight_Screen.dart';
//
// import '2dateOfBirth_screen2.dart';
// import '1name_screen1.dart';
//
//
// class OnboardingFlow extends StatefulWidget {
//   const OnboardingFlow({super.key});
//
//   @override
//   State<OnboardingFlow> createState() => _OnboardingFlowState();
// }
//
// class _OnboardingFlowState extends State<OnboardingFlow> {
//   final PageController _pageController = PageController();
//   int _currentPage = 0;
//   final int totalSteps = 7;
//
//   void _nextPage() {
//     if (_currentPage < totalSteps - 1) {
//       _pageController.nextPage(
//         duration: const Duration(milliseconds: 400),
//         curve: Curves.easeInOut,
//       );
//     }
//   }
//
//   void _prevPage() {
//     if (_currentPage > 0) {
//       _pageController.previousPage(
//         duration: const Duration(milliseconds: 400),
//         curve: Curves.easeInOut,
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(375, 812),
//       builder: (_, __) => Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               // Progress bar
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.arrow_back),
//                       onPressed: _prevPage,
//                     ),
//                     Expanded(
//                       child: LinearProgressIndicator(
//                         value: (_currentPage + 1) / totalSteps,
//                         backgroundColor: Colors.grey[300],
//                         color: Colors.pink,
//                         minHeight: 6.h,
//                         borderRadius: BorderRadius.circular(20.r),
//                       ),
//                     ),
//                     SizedBox(width: 8.w),
//                     Text(
//                       "${_currentPage + 1}/$totalSteps",
//                       style: TextStyle(fontSize: 14.sp),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Pages
//               Expanded(
//                 child: PageView(
//                   controller: _pageController,
//                   physics: const NeverScrollableScrollPhysics(),
//                   onPageChanged: (index) {
//                     setState(() => _currentPage = index);
//                   },
//                   children: [
//                     NameStep(onContinue: _nextPage),
//                     BirthdayStep(onContinue: _nextPage),
//                     WeightScreen(onContinue: _nextPage),
//
//                     // 👇 baaki steps yahan add karte jayenge
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
