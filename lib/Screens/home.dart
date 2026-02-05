import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../Widgets/Home_widgets/animated_bubble_bg.dart';
import '../Widgets/Home_widgets/phase_card.dart';
import '../Widgets/Home_widgets/ring_with_ticks.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ✅ Maintain selected wash days
  final List<String> _selectedDays = [];

  // ✅ Weekdays list
  final List<String> _weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final isTablet = screenWidth > 600;

        return ScreenUtilInit(
          designSize: isTablet ? const Size(600, 1024) : const Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return Scaffold(
              backgroundColor: const Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
              body: BubbleBackground(
                child: Column(
                  children: [

                    // 🔹 Top Bar
                    Padding(
                      padding: EdgeInsets.only(top: 20.h, left: 16.w, right: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Icon(Icons.water_drop_sharp, color: Colors.pink, size: isTablet ? 40.sp : 28.sp),
                          Text(
                            "SHE",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: isTablet ? 40.sp : 30.sp,
                            ),
                          ),
                          Icon(Icons.more_vert, color: Colors.black, size: isTablet ? 40.sp : 28.sp),
                        ],
                      ),
                    ),


              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 12.w), // responsive outer padding
                child: Container(
                  height: 35.h, // adjusted to better fit text + icon
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 4.r,
                        offset: Offset(0, 2.h),
                      ),
                    ],
                  ),
                  child: ListTile(
                    dense: true, // ✅ reduces default vertical padding
                    visualDensity: VisualDensity.compact, // ✅ even tighter vertically
                    contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 0.h),
                    leading: FaIcon(
                      FontAwesomeIcons.commentMedical,
                      size: 18.sp,
                      color: Colors.pinkAccent,
                    ),
                    title: Padding(
                      padding: EdgeInsets.only(left: 8.w),
                      child: Text(
                        "Doctor Appointment",
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    trailing: InkWell(
                      onTap: () {
                        Navigator.pushNamed(context, '/doctorsList');
                      },
                      borderRadius: BorderRadius.circular(8.r),
                      child: Icon(
                        Icons.arrow_forward_ios_sharp,
                        size: 16.sp,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ),
              ),


                    // Padding(
                    //   padding: const EdgeInsets.all(8.0),
                    //   child: Container(
                    //     height: 35.h,
                    //     decoration: BoxDecoration(
                    //       borderRadius: BorderRadius.circular(12.r),
                    //           color: Colors.white,
                    //     ),
                    //     child: Padding(
                    //       padding:  EdgeInsets.only(bottom: 18.0),
                    //       child: ListTile(
                    //         leading: FaIcon(FontAwesomeIcons.commentMedical),
                    //
                    //         title: Padding(
                    //           padding:  EdgeInsets.only(left: 12.0),
                    //           child: Text("Doctor Appointment"),
                    //         ),
                    //         trailing: InkWell(
                    //             onTap: (){
                    //               Navigator.pushNamed(context, '/doctorsList');
                    //             },
                    //             child: Icon(Icons.arrow_forward_ios_sharp)),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(height: 12.h,),
                    Expanded(
                      child: SafeArea(
                        top: false,
                        child: SingleChildScrollView(
                          padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 0.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 🔹 Period Card
                              Container(
                                padding: EdgeInsets.zero,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8C8DC),
                                  borderRadius: BorderRadius.circular(20.r),
                                  border: Border.all(color: Colors.pinkAccent),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 0.h),
                                      height: isTablet ? 450.h : 200.h,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(.8),
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(20.r),
                                          topLeft: Radius.circular(20.r),
                                        ),
                                      ),
                                      child: Center(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            CustomPaint(
                                              size: Size(100.w, 100.h),
                                              painter: RingWithTicksPainter(),
                                              child: Center(
                                                child: Column(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.water_drop, color: Colors.pink, size: isTablet ? 56.sp : 28.sp),
                                                    SizedBox(height: 2.h),
                                                    Text("Period", style: TextStyle(color: Colors.black87, fontSize: isTablet ? 25.sp : 14.sp)),
                                                    SizedBox(height: 2.h),
                                                    Text(
                                                      "4th",
                                                      style: TextStyle(
                                                        fontSize: isTablet ? 56.sp : 28.sp,
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                    Text("days", style: TextStyle(color: Colors.black87, fontSize: isTablet ? 26.sp : 14.sp)),
                                                    SizedBox(height: 2.h),
                                                    Text(
                                                      "Ovulation • 11 days left",
                                                      style: TextStyle(
                                                        fontSize: isTablet ? 22.sp : 12.sp,
                                                        color: Colors.black87,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    InkWell(
                                      onTap: () {
                                        Navigator.pushNamed(context, '/editPeriod');
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(20.r),
                                            bottomRight: Radius.circular(20.r),
                                          ),
                                          color: Colors.white.withOpacity(.8),
                                        ),
                                        padding: EdgeInsets.all(8.h),
                                        child: Center(
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.pink,
                                              shape: const StadiumBorder(),
                                              padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 8.h),
                                            ),
                                            onPressed: () {},
                                            child: Text(
                                              "Edit Period",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: isTablet ? 30.sp : 18.sp,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 20.h),

                              // 🔹 Menstrual Cycle Phases
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(color: Colors.pink, width: 1.5.w),
                                  color: Colors.white,
                                ),
                                padding: EdgeInsets.all(10.w),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Menstrual Cycle Phases",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: isTablet ? 24.sp : 16.sp,
                                          ),
                                        ),
                                        Icon(Icons.arrow_forward, color: Colors.pink, size: isTablet ? 32.sp : 20.sp),
                                      ],
                                    ),
                                    SizedBox(height: 12.h),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          PhaseCard(
                                            phaseNo: "1",
                                            title: "Menstrual",
                                            color: Colors.pink,
                                            imageUrl: "asset/mesuration_Image/m1.png",
                                          ),
                                          SizedBox(width: 12.w),
                                          PhaseCard(
                                            phaseNo: "2",
                                            title: "Follicular",
                                            color: Colors.blue,
                                            imageUrl: "asset/mesuration_Image/m1.png",
                                          ),
                                          SizedBox(width: 12.w),
                                          PhaseCard(
                                            phaseNo: "3",
                                            title: "Ovulation",
                                            color: Colors.orange,
                                            imageUrl: "asset/mesuration_Image/m1.png",
                                          ),
                                          SizedBox(width: 12.w),
                                          PhaseCard(
                                            phaseNo: "4",
                                            title: "Luteal",
                                            color: Colors.green,
                                            imageUrl: "asset/mesuration_Image/m1.png",
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 20.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}





























// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../Widgets/Home_widgets/animated_bubble_bg.dart';
// import '../Widgets/Home_widgets/phase_card.dart';
// import '../Widgets/Home_widgets/ring_with_ticks.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         // Detect screen width for responsive layout
//         final screenWidth = constraints.maxWidth;
//         final isTablet = screenWidth > 600;
//
//         return ScreenUtilInit(
//           designSize: isTablet ? const Size(600, 1024) : const Size(360, 690),
//           minTextAdapt: true,
//           splitScreenMode: true,
//           builder: (context, child) {
//             return Scaffold(
//               backgroundColor: const Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
//               body: BubbleBackground(
//                 child: Column(
//                   children: [
//                     // Top Bar
//                     Padding(
//                       padding: EdgeInsets.only(top: 22.h, left: 16.w, right: 16.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Icon(Icons.water_drop_sharp, color: Colors.pink, size:isTablet?40.sp: 28.sp),
//                           Text(
//                             "SHE",
//                             style: TextStyle(
//                               color: Colors.black,
//                               fontWeight: FontWeight.bold,
//                               fontSize: isTablet?40.sp:30.sp,
//                             ),
//                           ),
//                           Icon(Icons.more_vert, color: Colors.black, size:isTablet? 40.sp:28.sp),
//                         ],
//                       ),
//                     ),
//
//                     Expanded(
//
//                       child: SafeArea(
//                         child: SingleChildScrollView(
//                           padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 0.h),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               // Period Card
//                               Container(
//                                 padding: EdgeInsets.zero,
//                                 decoration: BoxDecoration(
//                                   color:  Color(0xFFF8C8DC),
//                                   borderRadius: BorderRadius.circular(20.r),
//                                   border: Border.all(color: Colors.pinkAccent),
//                                 ),
//                                 child: Column(
//                                   children: [
//                                     // Circular Ring
//                                     Container(
//                                       padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 0.h),
//                                       height: isTablet? 450.h:200.h,
//                                       decoration: BoxDecoration(
//                                         color: Colors.white.withOpacity(.8),
//                                         borderRadius: BorderRadius.only(
//                                           topRight: Radius.circular(20.r),
//                                           topLeft: Radius.circular(20.r),
//                                         ),
//                                       ),
//                                       child: Center(
//                                         child: Column(
//                                           mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             CustomPaint(
//                                               size: Size(100.w, 100.h),
//                                               painter: RingWithTicksPainter(),
//                                               child: Center(
//                                                 child: Column(
//                                                   mainAxisAlignment: MainAxisAlignment.center,
//                                                   children: [
//                                                     Icon(Icons.water_drop, color: Colors.pink, size:isTablet?56.sp: 28.sp),
//                                                     SizedBox(height: 2.h),
//                                                     Text("Period",
//                                                         style: TextStyle(color: Colors.black87, fontSize: isTablet?25.sp:14.sp)),
//                                                     SizedBox(height: 2.h),
//                                                     Text(
//                                                       "4th",
//                                                       style: TextStyle(
//                                                         fontSize:isTablet?56.sp: 28.sp,
//                                                         fontWeight: FontWeight.bold,
//                                                         color: Colors.black,
//                                                       ),
//                                                     ),
//                                                     Text("days",
//                                                         style: TextStyle(color: Colors.black87, fontSize:isTablet?26.sp: 14.sp)),
//                                                     SizedBox(height: 2.h),
//                                                     Text(
//                                                       "Ovulation • 11 days left",
//                                                       style: TextStyle(
//                                                         fontSize: isTablet?22.sp:12.sp,
//                                                         color: Colors.black87,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//
//                                     // Edit Button
//                                     InkWell(
//                                       onTap: () {
//                                         Navigator.pushNamed(context, '/editPeriod');
//                                       },
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.only(
//                                             bottomLeft: Radius.circular(20.r),
//                                             bottomRight: Radius.circular(20.r),
//                                           ),
//                                           color: Colors.white.withOpacity(.8),
//                                         ),
//                                         padding: EdgeInsets.all(8.h),
//                                         child: Center(
//                                           child: ElevatedButton(
//                                             style: ElevatedButton.styleFrom(
//                                               backgroundColor: Colors.pink,
//                                               shape: const StadiumBorder(),
//                                               padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 8.h),
//                                             ),
//                                             onPressed: () {},
//                                             child: Text(
//                                               "Edit Period",
//                                               style: TextStyle(
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.bold,
//                                                 fontSize:isTablet?30.sp: 18.sp,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//
//                               SizedBox(height: 30.h),
//
//                               // Menstrual Cycle Phases
//                               Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(12.r),
//                                   border: Border.all(color: Colors.pink, width: 1.5.w),
//                                   color: Colors.white,
//                                 ),
//                                 padding: EdgeInsets.all(10.w),
//                                 child: Column(
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text(
//                                           "Menstrual Cycle Phases",
//                                           style: TextStyle(
//                                             fontWeight: FontWeight.bold,
//                                             fontSize:isTablet?24.sp: 16.sp,
//                                           ),
//                                         ),
//                                         Icon(Icons.arrow_forward, color: Colors.pink, size:isTablet?32.sp: 20.sp),
//                                       ],
//                                     ),
//                                     SizedBox(height: 12.h),
//                                     SingleChildScrollView(
//                                       scrollDirection: Axis.horizontal,
//                                       child: Row(
//                                         children: [
//                                           PhaseCard(
//                                             phaseNo: "1",
//                                             title: "Menstrual",
//                                             color: Colors.pink,
//                                             imageUrl: "asset/mesuration_Image/m1.png",
//                                           ),
//                                           SizedBox(width: 12.w),
//                                           PhaseCard(
//                                             phaseNo: "2",
//                                             title: "Follicular",
//                                             color: Colors.blue,
//                                             imageUrl: "asset/mesuration_Image/m1.png",
//                                           ),
//                                           SizedBox(width: 12.w),
//                                           PhaseCard(
//                                             phaseNo: "3",
//                                             title: "Ovulation",
//                                             color: Colors.orange,
//                                             imageUrl: "asset/mesuration_Image/m1.png",
//                                           ),
//                                           SizedBox(width: 12.w),
//                                           PhaseCard(
//                                             phaseNo: "4",
//                                             title: "Luteal",
//                                             color: Colors.green,
//                                             imageUrl: "asset/mesuration_Image/m1.png",
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//






















// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../Widgets/Home_widgets/animated_bubble_bg.dart';
// import '../Widgets/Home_widgets/phase_card.dart';
// import '../Widgets/Home_widgets/ring_with_ticks.dart';
//
//
//
//
// class HomeScreen extends StatelessWidget {
//
//   @override
//   Widget build(BuildContext context) {
//
//     ScreenUtil.init(
//       context,
//       designSize: Size(360, 690),
//       minTextAdapt: true,
//       splitScreenMode: true,
//     );
//
//     return Scaffold(
//       backgroundColor: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
//       body: BubbleBackground(
//         child: Column(
//           children: [
//             // Top Bar
//             Padding(
//               padding: EdgeInsets.only(top: 22.h, left: 16.w, right: 16.w),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Icon(Icons.water_drop_sharp, color: Colors.pink, size: 28.sp),
//                   Text(
//                     "SHE",
//                     style: TextStyle(
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 30.sp),
//                   ),
//                   Icon(Icons.more_vert, color: Colors.black, size: 28.sp),
//                 ],
//               ),
//             ),
//
//             Expanded(
//               child: SafeArea(
//                 child: SingleChildScrollView(
//                   padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 30.h),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Period Card
//                       Container(
//                         padding: EdgeInsets.zero,
//                         decoration: BoxDecoration(
//                           color: Color(0xFFF8C8DC),
//                           borderRadius: BorderRadius.circular(20.r),
//                           border: Border.all(color: Colors.pinkAccent),
//                         ),
//                         child: Column(
//                           children: [
//                             // Circular Ring
//                             Container(
//                               padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
//                               height: 200.h,
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(.8),
//                                 borderRadius: BorderRadius.only(
//                                   topRight: Radius.circular(20.r),
//                                   topLeft: Radius.circular(20.r),
//                                 ),
//                               ),
//                               child: Center(
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     CustomPaint(
//                                       size: Size(100.w, 100.h),
//                                       painter: RingWithTicksPainter(),
//                                       child: Center(
//                                         child: Column(
//                                           mainAxisAlignment: MainAxisAlignment.center,
//                                           children: [
//                                             Icon(Icons.water_drop, color: Colors.pink, size: 28.sp),
//                                             SizedBox(height: 2.h),
//                                             Text("Period", style: TextStyle(color: Colors.black87, fontSize: 14.sp)),
//                                             SizedBox(height: 2.h),
//                                             Text(
//                                               "4th",
//                                               style: TextStyle(
//                                                 fontSize: 28.sp,
//                                                 fontWeight: FontWeight.bold,
//                                                 color: Colors.black,
//                                               ),
//                                             ),
//                                             Text("days", style: TextStyle(color: Colors.black87, fontSize: 14.sp)),
//                                             SizedBox(height: 2.h),
//                                             Text(
//                                               "Ovulation • 11 days left",
//                                               style: TextStyle(
//                                                 fontSize: 12.sp,
//                                                 color: Colors.black87,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//
//                             // Edit Button
//                             InkWell(
//                               onTap: () {
//                                 Navigator.pushNamed(context, '/editPeriod');
//                               },
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.only(
//                                       bottomLeft: Radius.circular(20.r),
//                                       bottomRight: Radius.circular(20.r),
//                                     ),
//                                     color: Colors.white.withOpacity(.8)),
//                                 padding: EdgeInsets.all(8.h),
//                                 child: Center(
//                                   child: ElevatedButton(
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: Colors.pink,
//                                       shape: StadiumBorder(),
//                                       padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 8.h),
//                                     ),
//                                     onPressed: () {},
//                                     child: Text(
//                                       "Edit Period",
//                                       style: TextStyle(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 18.sp),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       SizedBox(height: 30.h),
//
//                       // Menstrual Cycle Phases
//                       Container(
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12.r),
//                           border: Border.all(color: Colors.pink, width: 1.5.w),
//                           color: Colors.white,
//                         ),
//                         padding: EdgeInsets.all(10.w),
//                         child: Column(
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text(
//                                   "Menstrual Cycle Phases",
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 16.sp,
//                                   ),
//                                 ),
//                                 Icon(Icons.arrow_forward, color: Colors.pink, size: 20.sp),
//                               ],
//                             ),
//                             SizedBox(height: 12.h),
//                             SingleChildScrollView(
//                               scrollDirection: Axis.horizontal,
//                               child: Row(
//                                 children: [
//                                   PhaseCard(
//                                     phaseNo: "1",
//                                     title: "Menstrual",
//                                     color: Colors.pink,
//                                     imageUrl: "asset/mesuration_Image/m1.png",
//                                   ),
//                                   SizedBox(width: 12.w),
//                                   PhaseCard(
//                                     phaseNo: "2",
//                                     title: "Follicular",
//                                     color: Colors.blue,
//                                     imageUrl: "asset/mesuration_Image/m1.png",
//                                   ),
//                                   SizedBox(width: 12.w),
//                                   PhaseCard(
//                                     phaseNo: "3",
//                                     title: "Ovulation",
//                                     color: Colors.orange,
//                                     imageUrl: "asset/mesuration_Image/m1.png",
//                                   ),
//                                   SizedBox(width: 12.w),
//                                   PhaseCard(
//                                     phaseNo: "4",
//                                     title: "Luteal",
//                                     color: Colors.green,
//                                     imageUrl: "asset/mesuration_Image/m1.png",
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
