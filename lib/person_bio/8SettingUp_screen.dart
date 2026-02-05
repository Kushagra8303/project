import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  double progress = 0; // 0 to 100
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    _startLoadingSequence();
  }

  void _startLoadingSequence() async {
    await _animateTo(17, minDelay: 1000, maxDelay: 2000);
    await _animateTo(38, minDelay: 1500, maxDelay: 2000);
    await _animateTo(74, minDelay: 1000, maxDelay: 2500);
    await _animateTo(98, minDelay: 1000, maxDelay: 2000);
    await _animateTo(100, minDelay: 0, maxDelay: 500);

    // Navigate only after reaching 100%
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/wrapper');
    }
  }

  Future<void> _animateTo(double target, {int minDelay = 1000, int maxDelay = 3000}) async {
    double start = progress;
    double diff = target - start;
    int duration = minDelay + random.nextInt(maxDelay - minDelay);
    int stepDuration = max(1, (duration / diff).round()); // avoid zero division

    for (double i = start; i <= target; i++) {
      await Future.delayed(Duration(milliseconds: stepDuration));
      if (!mounted) return;
      setState(() {
        progress = i.clamp(0, 100);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 100.h),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'We\'re setting up your\npersonalized calendar...',
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          height: 1.3, // Line height
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 250.w,
                        height: 250.w,
                        child: CircularProgressIndicator(
                          value: progress / 100,
                          strokeWidth: 10.w,
                          backgroundColor: Colors.grey[300],
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF7AA7)),
                        ),
                      ),
                      Text(
                        '${progress.toStringAsFixed(0)}%',
                        style: TextStyle(fontSize: 48.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

























//
//
//
// class LoadingScreen extends StatefulWidget {
//   const LoadingScreen({super.key});
//
//   @override
//   State<LoadingScreen> createState() => _LoadingScreenState();
// }
//
// class _LoadingScreenState extends State<LoadingScreen> with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2), // Simulate a loading time
//     );
//
//     // This animation will control the progress from 0.0 to 0.65 (65%)
//     _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller)
//       ..addListener(() {
//         setState(() {});
//       });
//
//     _controller.forward();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // You can set status bar color if needed, similar to the image
//     // SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24.w),
//           child: Column(
//             children: [
//               SizedBox(height: 50.h), // Top padding
//               Align(
//                 alignment: Alignment.topLeft,
//                 child: Text(
//                   'We\'re setting up your\npersonalized calendar...',
//                   style: TextStyle(
//                     fontSize: 24.sp,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black,
//                     height: 1.3, // Line height
//                   ),
//                 ),
//               ),
//               SizedBox(height: 100.h), // Space between text and progress
//               Expanded(
//                 child: Center(
//                   child: SizedBox(
//                     width: 400.w, // Adjust size of the progress indicator
//                     height: 280.w,
//                     child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         CircularProgressIndicator(
//                            // Radius of the circle
//                           value: _animation.value, // Current progress
//                           strokeWidth: 8.w, // Thickness of the progress bar
//                           backgroundColor: Colors.grey.shade200, // Background circle color
//                           valueColor:  AlwaysStoppedAnimation<Color>(
//                             Color(0xFFFE4C7C), // Pink color from the image
//                           ),
//                         ),
//                         Text(
//                           '${(_animation.value * 100).toInt()}%',
//                           style: TextStyle(
//                             fontSize: 40.sp,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               // Bottom text
//               Align(
//                 alignment: Alignment.bottomCenter,
//                 child: Padding(
//                   padding: EdgeInsets.only(bottom: 20.h),
//                   child: Text(
//                     'This will just take a moment.',
//                     style: TextStyle(
//                       fontSize: 14.sp,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
