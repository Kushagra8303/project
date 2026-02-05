import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Widgets/Tracker_screen_widgets/chip_widget.dart';
import '../Widgets/Tracker_screen_widgets/section_title_widget.dart';

import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PeriodTrackerScreen extends StatefulWidget {
  const PeriodTrackerScreen({super.key});

  @override
  State<PeriodTrackerScreen> createState() => _PeriodTrackerScreenState();
}

class _PeriodTrackerScreenState extends State<PeriodTrackerScreen> {
  final Set<String> _selectedChips = {};

  String _monthName(int month) {
    const months = [
      "January","February","March","April","May","June",
      "July","August","September","October","November","December"
    ];
    return months[month - 1];
  }

  String _weekdayName(int weekday) {
    const weekdays = ["Sun","Mon","Tue","Wed","Thu","Fri","Sat"];
    return weekdays[weekday % 7];
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final startOfWeek = today.subtract(Duration(days: today.weekday % 7));

    return Scaffold(
      backgroundColor: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Calendar
              Padding(
                padding: EdgeInsets.all(8.w),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFFC6C85).withOpacity(.1),
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: Colors.pinkAccent, width: 1.w),
                  ),
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${today.day} ${_monthName(today.month)}",
                        style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(7, (index) {
                          final currentDay = startOfWeek.add(Duration(days: index));
                          final isToday = currentDay.day == today.day &&
                              currentDay.month == today.month &&
                              currentDay.year == today.year;
                          return Column(
                            children: [
                              Text(_weekdayName(currentDay.weekday),
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold)),
                              SizedBox(height: 6.h),
                              CircleAvatar(
                                radius: 20.r,
                                backgroundColor: isToday
                                    ? Colors.pinkAccent.shade100
                                    : Colors.transparent,
                                child: Text(
                                  currentDay.day.toString(),
                                  style: TextStyle(
                                      color: isToday ? Colors.black : Colors.grey),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),

              // My Cycle Section
              Container(
                margin: EdgeInsets.all(16.w),
                padding: EdgeInsets.all(16.w),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[850]!.withOpacity(.1),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.black),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("My Cycle",
                        style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    SizedBox(height: 8.h),
                    Text("Period starts today",
                        style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 6.h),
                    Text("Tap here if period starts today!",
                        style: TextStyle(color: Colors.pinkAccent)),
                  ],
                ),
              ),

              // Sexual Activity
              SectionTitle(title: "Sexual activity"),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ChipWidget(
                        icon: Icons.favorite,
                        label: "Unprotected sex",
                        color: Colors.pinkAccent,
                        selectedChips: _selectedChips),
                    ChipWidget(
                        icon: Icons.shield,
                        label: "Protected sex",
                        color: Colors.greenAccent,
                        selectedChips: _selectedChips),
                    ChipWidget(
                        icon: Icons.self_improvement,
                        label: "Masturbation",
                        color: Colors.orange,
                        selectedChips: _selectedChips),
                    ChipWidget(
                        icon: FontAwesomeIcons.kiss,
                        label: "Kissing",
                        color: Colors.purpleAccent,
                        selectedChips: _selectedChips),
                  ],
                ),
              ),

              // Symptoms
              SectionTitle(title: "Symptoms", onTap: () {}),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Wrap(

                  spacing: 58.w,
                  runSpacing: 20.h,
                  children: [
                    ChipWidget(icon: Icons.warning, label: "Abdominal pain", color: Colors.redAccent, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.bloodtype, label: "Spotting", color: Colors.pink, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.battery_alert, label: "Fatigue", color: Colors.blue, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.fastfood, label: "Bloating", color: Colors.orange, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.bolt, label: "Cramps", color: Colors.amber, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.face, label: "Headache", color: Colors.teal, selectedChips: _selectedChips),
                  ],
                ),
              ),

              // Moods
              SectionTitle(title: "Moods", onTap: () {}),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Wrap(
                  spacing: 58.w,
                  runSpacing: 20.h,
                  children: [
                    ChipWidget(icon: Icons.bedtime, label: "Sleepy", color: Colors.purpleAccent, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.sentiment_dissatisfied, label: "Stressed", color: Colors.red, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.emoji_emotions, label: "Emotional", color: Colors.orange, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.sentiment_satisfied, label: "Normal", color: Colors.green, selectedChips: _selectedChips),
                    ChipWidget(icon: Icons.sentiment_very_dissatisfied, label: "Sad", color: Colors.blue, selectedChips: _selectedChips),
                  ],
                ),
              ),

              // Contraception
              SectionTitle(title: "Contraception"),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: [
                    ChipWidget(icon: Icons.medication, label: "Yesterday's pill", color: Colors.pinkAccent, selectedChips: _selectedChips),
                    SizedBox(width: 20.w),
                    ChipWidget(icon: Icons.medication_liquid, label: "Today's pill", color: Colors.pinkAccent, selectedChips: _selectedChips),
                  ],
                ),
              ),

              SizedBox(height: 50.h),
            ],
          ),
        ),
      ),
    );
  }
}






















//
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
//
// class PeriodTrackerScreen extends StatefulWidget {
//   const PeriodTrackerScreen({super.key});
//
//   @override
//   State<PeriodTrackerScreen> createState() => _PeriodTrackerScreenState();
// }
//
// class _PeriodTrackerScreenState extends State<PeriodTrackerScreen> {
//   // Track selected chips
//   final Set<String> _selectedChips = {};
//
//   /// Month names
//   String _monthName(int month) {
//     const months = [
//       "January",
//       "February",
//       "March",
//       "April",
//       "May",
//       "June",
//       "July",
//       "August",
//       "September",
//       "October",
//       "November",
//       "December"
//     ];
//     return months[month - 1];
//   }
//
//   /// Weekday names
//   String _weekdayName(int weekday) {
//     const weekdays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
//     return weekdays[weekday % 7];
//   }
//
//   Widget buildSectionTitle(String title, {VoidCallback? onTap}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title,
//               style: const TextStyle(
//                   fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
//           if (onTap != null)
//             GestureDetector(
//               onTap: onTap,
//               child: const Text("Show all",
//                   style: TextStyle(fontSize: 14, color: Colors.pinkAccent)),
//             )
//         ],
//       ),
//     );
//   }
//
//   Widget buildChip(IconData icon, String label, Color color) {
//     final bool isSelected = _selectedChips.contains(label);
//
//     return GestureDetector(
//       onTap: () {
//         setState(() {
//           if (isSelected) {
//             _selectedChips.remove(label);
//           } else {
//             _selectedChips.add(label);
//           }
//         });
//       },
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 26,
//             backgroundColor:
//             isSelected ? color.withOpacity(0.2) : Colors.grey.shade200,
//             child: Icon(icon, color: isSelected ? color : Colors.grey, size: 26),
//           ),
//           const SizedBox(height: 6),
//           Text(label,
//               style: TextStyle(
//                   color: isSelected ? color : Colors.black, fontSize: 12),
//               textAlign: TextAlign.center),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final today = DateTime.now();
//     final startOfWeek = today.subtract(Duration(days: today.weekday % 7));
//
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header Calendar
//               Container(
//                 color: Colors.grey[100],
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "${today.day} ${_monthName(today.month)}",
//                       style: const TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black),
//                     ),
//                     const SizedBox(height: 10),
//
//                     // Weekdays with dates
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: List.generate(7, (index) {
//                         final currentDay =
//                         startOfWeek.add(Duration(days: index));
//
//                         final isToday = currentDay.day == today.day &&
//                             currentDay.month == today.month &&
//                             currentDay.year == today.year;
//
//                         return Column(
//                           children: [
//                             Text(
//                               _weekdayName(currentDay.weekday),
//                               style: const TextStyle(
//                                   color: Colors.grey,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold),
//                             ),
//                             const SizedBox(height: 6),
//                             CircleAvatar(
//                               radius: 20,
//                               backgroundColor:
//                               isToday ? Colors.pinkAccent : Colors.transparent,
//                               child: Text(
//                                 currentDay.day.toString(),
//                                 style: TextStyle(
//                                   color: isToday ? Colors.black : Colors.grey,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         );
//                       }),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // My Cycle Section
//               Container(
//                 margin: const EdgeInsets.all(16),
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[850],
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: const [
//                     Text("My Cycle",
//                         style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white)),
//                     SizedBox(height: 8),
//                     Text("Period starts today",
//                         style: TextStyle(color: Colors.white70)),
//                     SizedBox(height: 6),
//                     Text("Tap here if period starts today!",
//                         style: TextStyle(color: Colors.pinkAccent)),
//                   ],
//                 ),
//               ),
//
//               // Sexual Activity
//               buildSectionTitle("Sexual activity"),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     buildChip(Icons.favorite, "Unprotected sex", Colors.pinkAccent),
//                     buildChip(Icons.shield, "Protected sex", Colors.greenAccent),
//                     buildChip(Icons.self_improvement, "Masturbation", Colors.orange),
//                     buildChip(FontAwesomeIcons.kiss, "Kissing", Colors.purpleAccent),
//                   ],
//                 ),
//               ),
//
//               // Symptoms
//               buildSectionTitle("Symptoms", onTap: () {}),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Wrap(
//                   spacing: 20,
//                   runSpacing: 20,
//                   children: [
//                     buildChip(Icons.warning, "Abdominal pain", Colors.redAccent),
//                     buildChip(Icons.bloodtype, "Spotting", Colors.pink),
//                     buildChip(Icons.battery_alert, "Fatigue", Colors.blue),
//                     buildChip(Icons.fastfood, "Bloating", Colors.orange),
//                     buildChip(Icons.bolt, "Cramps", Colors.yellow),
//                     buildChip(Icons.face, "Headache", Colors.teal),
//                   ],
//                 ),
//               ),
//
//               // Moods
//               buildSectionTitle("Moods", onTap: () {}),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Wrap(
//                   spacing: 20,
//                   runSpacing: 20,
//                   children: [
//                     buildChip(Icons.bedtime, "Sleepy", Colors.purpleAccent),
//                     buildChip(Icons.sentiment_dissatisfied, "Stressed", Colors.red),
//                     buildChip(Icons.emoji_emotions, "Emotional", Colors.orange),
//                     buildChip(Icons.sentiment_satisfied, "Normal", Colors.green),
//                     buildChip(Icons.sentiment_very_dissatisfied, "Sad", Colors.blue),
//                   ],
//                 ),
//               ),
//
//               // Contraception
//               buildSectionTitle("Contraception"),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Row(
//                   children: [
//                     buildChip(Icons.medication, "Yesterday's pill", Colors.pinkAccent),
//                     const SizedBox(width: 20),
//                     buildChip(Icons.medication_liquid, "Today's pill", Colors.pinkAccent),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 50),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

















