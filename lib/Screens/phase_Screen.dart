// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class ScaledCarouselScreen extends StatefulWidget {
  const ScaledCarouselScreen({super.key});

  @override
  State<ScaledCarouselScreen> createState() => _ScaledCarouselScreenState();
}

class _ScaledCarouselScreenState extends State<ScaledCarouselScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.42);
  final List<String> images = [
    // Replace these with your asset paths or network URLs
    'asset/mesuration_Image/m1.png',
    'asset/mesuration_Image/m1.png',
    'asset/mesuration_Image/m1.png',
    'asset/mesuration_Image/m1.png',
    'asset/mesuration_Image/m1.png',

  ];

  double currentPageValue = 0.0;

  @override
  void initState() {
    super.initState();
    // initialize currentPageValue with initialPage
    currentPageValue = _pageController.initialPage.toDouble();
    _pageController.addListener(() {
      // update state with current page (fractional)
      setState(() {
        currentPageValue = _pageController.hasClients
            ? (_pageController.page ?? _pageController.initialPage.toDouble())
            : _pageController.initialPage.toDouble();
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Customize these to change scaling behavior
  static const double maxScale = 1.0;   // scale for centered item
  static const double minScale = 0.82;  // scale for distant items

  @override
  Widget build(BuildContext context) {
    // page height responsive using screenutil
    final double carouselHeight = 320.h;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              'Scaled Horizontal Carousel',
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(
            height: carouselHeight,
            child: PageView.builder(
              controller: _pageController,
              itemCount: images.length,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                // compute scale based on distance from current page
                final double distance = (currentPageValue - index).abs();
                // clamp distance effect and invert to get scale
                final double scale =
                (maxScale - (distance * (maxScale - minScale))).clamp(minScale, maxScale);
      
                // compute vertical translation so scaled-down items look centered
                final double verticalTranslation = (1 - scale) * 40.h;
      
                return Transform.translate(
                  offset: Offset(0, verticalTranslation),
                  child: Transform.scale(
                    scale: scale,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
                      child: GestureDetector(
                        onTap: () {
                          // animate to tapped page
                          _pageController.animateToPage(
                            index,
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOut,
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 12.r,
                                offset: Offset(0, 6.h),
                              )
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20.r),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                // Image: use Image.network or Image.asset
                                Image.asset(

                                  images[index],
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey[300],
                                      child: Center(
                                        child: Icon(Icons.broken_image, size: 48.r),
                                      ),
                                    );
                                  },

                                ),
                                // gradient overlay + title for nicer look
                                Positioned(
                                  left: 0,
                                  right: 0,
                                  bottom: 0,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                        colors: [
                                          Colors.black.withOpacity(0.6),
                                          Colors.black.withOpacity(0.0),
                                        ],
                                      ),
                                    ),
                                    child: Text(
                                      'Item ${index + 1}',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 18.h),
          // optional page indicator
          // _buildIndicator(),

        ],
      ),
    );
  }

  Widget _buildIndicator() {
    return SizedBox(
      height: 28.h,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(images.length, (i) {
            final bool isActive = (currentPageValue.round() == i);
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: EdgeInsets.symmetric(horizontal: 6.w),
              width: isActive ? 28.w : 10.w,
              height: 8.h,
              decoration: BoxDecoration(
                color: isActive ? Colors.blueAccent : Colors.grey[300],
                borderRadius: BorderRadius.circular(8.r),
              ),
            );
          }),
        ),
      ),
    );
  }
}






















// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
//
//
// class PhasesScreen extends StatefulWidget {
//   const PhasesScreen({super.key});
//
//   @override
//   State<PhasesScreen> createState() => _PhasesScreenState();
// }
//
// class _PhasesScreenState extends State<PhasesScreen> {
//   final PageController _pageController = PageController(viewportFraction: 0.85);
//   double _currentPage = 0.0;
//
//   final List<Map<String, dynamic>> _phases = [
//     {
//       "title": "Menstrual Phase",
//       "subtitle": "Current phase",
//       "image":
//       "https://cdn-icons-png.flaticon.com/512/7069/7069345.png",
//       "bgColor": const Color(0xFFFFE5E5),
//       "what": "This phase marks the start of your cycle, where the uterine lining sheds and exits the body as menstrual blood.",
//       "symptoms": "You may experience cramps, fatigue, mood swings, and lower back pain.",
//       "fertilization": "Low",
//       "desc": "Very low; your body is shedding the unfertilized egg.",
//       "fertilizationColor": Colors.blue,
//     },
//     {
//       "title": "Follicular Phase",
//       "subtitle": "Future phase",
//       "image":
//       "https://cdn-icons-png.flaticon.com/512/7069/7069345.png",
//       "bgColor": const Color(0xFFE5E7FF),
//       "what": "During this phase, your body prepares for ovulation. Follicles in the ovaries mature, with one egg becoming dominant.",
//       "symptoms": "You might feel energized, with clearer skin and a more positive mood.",
//       "fertilization": "Medium",
//       "desc": "Increasing; your body is preparing to release an egg.",
//       "fertilizationColor": Colors.orange,
//     },
//     {
//       "title": "Ovulation Phase",
//       "subtitle": "Future phase",
//       "image":
//       "https://cdn-icons-png.flaticon.com/512/7069/7069345.png",
//       "bgColor": const Color(0xFFFFF1CC),
//       "what": "Ovulation is when the mature egg is released from the ovary and is ready to be fertilized.",
//       "symptoms": "You may notice a slight rise in body temperature, increased cervical mucus, and heightened libido.",
//       "fertilization": "High",
//       "desc": "Highest; this is the most fertile time of your cycle.",
//       "fertilizationColor": Colors.pinkAccent,
//     },
//     {
//       "title": "Luteal Phase",
//       "subtitle": "Future phase",
//       "image":
//       "https://cdn-icons-png.flaticon.com/512/7069/7069345.png",
//       "bgColor": const Color(0xFFE0F4F3),
//       "what": "After ovulation, the body prepares for a potential pregnancy. If the egg isn't fertilized, the body will prepare to start the cycle again.",
//       "symptoms": "You may experience bloating, breast tenderness, mood swings, and cravings, known as PMS (premenstrual syndrome).",
//       "fertilization": "Low",
//       "desc": "Low; the fertile window has passed.",
//       "fertilizationColor": Colors.blue,
//     },
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _pageController.addListener(() {
//       setState(() {
//         _currentPage = _pageController.page ?? 0.0;
//       });
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: PageView.builder(
//           controller: _pageController,
//           itemCount: _phases.length,
//           itemBuilder: (context, index) {
//             final phase = _phases[index];
//             double scale = (_currentPage - index).abs() < 1
//                 ? 1 - (_currentPage - index).abs() * 0.2
//                 : 0.8;
//             double opacity =
//             (_currentPage - index).abs() < 1 ? 1.0 : 0.6;
//
//             return AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20.r),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.shade200,
//                     blurRadius: 8,
//                     offset: const Offset(0, 3),
//                   )
//                 ],
//               ),
//               child: SingleChildScrollView(
//                 physics: const BouncingScrollPhysics(),
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 20.w),
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20.h),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Icon(Icons.close, size: 24.sp, color: Colors.black),
//                         ],
//                       ),
//                       SizedBox(height: 30.h),
//                       AnimatedScale(
//                         scale: scale,
//                         duration: const Duration(milliseconds: 300),
//                         curve: Curves.easeInOut,
//                         child: CircleAvatar(
//                           radius: 90.r,
//                           backgroundColor: phase["bgColor"],
//                           backgroundImage: NetworkImage(phase["image"]),
//                         ),
//                       ),
//                       SizedBox(height: 25.h),
//                       Opacity(
//                         opacity: opacity,
//                         child: Column(
//                           children: [
//                             Text(
//                               phase["title"],
//                               style: TextStyle(
//                                 fontSize: 22.sp,
//                                 fontWeight: FontWeight.w700,
//                                 color: Colors.black,
//                               ),
//                             ),
//                             SizedBox(height: 6.h),
//                             Text(
//                               phase["subtitle"],
//                               style: TextStyle(
//                                 fontSize: 14.sp,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                             SizedBox(height: 20.h),
//                             _infoCard("What Happens:", phase["what"]),
//                             SizedBox(height: 12.h),
//                             _infoCard("Symptoms:", phase["symptoms"]),
//                             SizedBox(height: 12.h),
//                             _fertilizationCard(
//                               phase["fertilization"],
//                               phase["desc"],
//                               phase["fertilizationColor"],
//                             ),
//                             SizedBox(height: 30.h),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   Widget _infoCard(String title, String desc) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(14.w),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title,
//               style: TextStyle(
//                   fontWeight: FontWeight.w700, fontSize: 14.sp)),
//           SizedBox(height: 4.h),
//           Text(desc,
//               style: TextStyle(
//                   fontSize: 13.sp, color: Colors.grey.shade700, height: 1.4)),
//         ],
//       ),
//     );
//   }
//
//   Widget _fertilizationCard(String level, String desc, Color color) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(14.w),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text("Fertilization Chances:",
//                   style: TextStyle(
//                       fontWeight: FontWeight.w700, fontSize: 14.sp)),
//               SizedBox(width: 8.w),
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(6.r),
//                 ),
//                 child: Text(
//                   level,
//                   style: TextStyle(
//                       fontSize: 12.sp,
//                       fontWeight: FontWeight.w600,
//                       color: color),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 6.h),
//           Text(desc,
//               style: TextStyle(
//                   fontSize: 13.sp, color: Colors.grey.shade700, height: 1.4)),
//         ],
//       ),
//     );
//   }
// }
