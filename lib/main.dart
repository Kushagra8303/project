
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:she/Screens/signUpScreen.dart';
import 'package:she/Screens/signIn_screen.dart';
import 'package:she/Screens/splash_Screen.dart';
import 'package:she/person_bio/8SettingUp_screen.dart';
import 'package:she/person_bio/OnboardingFlow.dart';
import 'package:she/wrapperPage.dart';

import 'Screens/calender_Screen.dart';
import 'Screens/doctors_screen.dart';
import 'Screens/home.dart';
import 'Screens/phase_Screen.dart';

void main() {
  runApp( MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Use LayoutBuilder to get screen constraints
    return LayoutBuilder(
      builder: (context, constraints) {
        // Check screen width to decide designSize
        final screenWidth = constraints.maxWidth;
        final isTablet = screenWidth > 600;

        return ScreenUtilInit(
          designSize: isTablet ? Size(600, 1024) : Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              routes: {
                '/': (context) => FirstScreen(),
                '/wrapper': (context) => WrapperPage(),
                '/home': (context) => HomeScreen(),
                '/editPeriod': (context) => EditPeriodScreen(),
                "/loading": (context) => LoadingScreen(),
                "/signUp": (context) => SignUpScreen(),
                "/signIn": (context) => LoginScreen(),
                "/onboardingFlow": (context) => OnboardingFlow(),
                '/doctorsList': (context) => DoctorsListScreen(),
              },
            );
          },
        );
      },
    );
  }
}

















// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:she/Screens/signUpScreen.dart';
// import 'package:she/Screens/signIn_screen.dart';
// import 'package:she/Screens/splash_Screen.dart';
// import 'package:she/person_bio/8SettingUp_screen.dart';
// import 'package:she/person_bio/OnboardingFlow.dart';
//
// import 'package:she/wrapperPage.dart';
//
// import 'Screens/calender_Screen.dart';
// import 'Screens/home.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return ScreenUtilInit(
//       designSize:  Size(360, 690), // 👈 apne design ka base size
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (context, child) {
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//           routes: {
//             '/': (context) => FirstScreen(),//OnboardingFlow(),
//             //FirstScreen(),//MainScreen(),
//             '/wrapper': (context) => WrapperPage(),
//             '/home': (context) => HomeScreen(),
//             '/editPeriod': (context) => EditPeriodScreen(),
//             "/loading": (context) =>LoadingScreen(),
//             "/signUp": (context) => SignUpScreen(),
//             "/signIn": (context) => LoginScreen(),
//
//             "/onboardingFlow":(context)=>OnboardingFlow(),
//           }
//         );
//       },
//     );
//   }
// }
//
//
//
//
//
