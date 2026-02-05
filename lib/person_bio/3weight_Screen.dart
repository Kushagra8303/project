

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '4height_screen.dart';

class WeightScreen extends StatefulWidget {
  final VoidCallback onContinue;
  const WeightScreen({super.key, required this.onContinue});

  @override
  State<WeightScreen> createState() => _WeightScreenState();
}

class _WeightScreenState extends State<WeightScreen> {
  double _currentWeight = 60.0;
  bool _isKg = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w,vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 32.h),
            Text("What's your weight?",
                style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
            SizedBox(height: 48.h),

            // Unit Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UnitButton(
                  text: 'kg',
                  selected: _isKg,
                  onTap: () => setState(() => _isKg = true),
                ),
                SizedBox(width: 16.w),
                UnitButton(
                  text: 'lb',
                  selected: !_isKg,
                  onTap: () => setState(() => _isKg = false),
                ),
              ],
            ),

            SizedBox(height: 48.h),

            // Value Display
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(_currentWeight.toStringAsFixed(1),
                    style: TextStyle(
                        fontSize: 64.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
                SizedBox(width: 8.w),
                Text(_isKg ? 'kg' : 'lb',
                    style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600])),
              ],
            ),

            SizedBox(height: 48.h),

            // Weight Ruler
            WeightRuler(
              initialValue: _currentWeight,
              minValue: 30,
              maxValue: 120,
              divisions: 100,
              onChanged: (value) {
                setState(() => _currentWeight = value);
              },
            ),

            const Spacer(),

            // Continue Button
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
                onPressed: widget.onContinue,
                child:  Text("Continue", style: TextStyle(fontSize: 18.sp,color: Colors.white,fontWeight:FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////
////////////////////////////////////////////////////////

class WeightRuler extends StatefulWidget {
  final double initialValue;
  final double minValue;
  final double maxValue;
  final int divisions;
  final ValueChanged<double> onChanged;

  const WeightRuler({
    super.key,
    required this.initialValue,
    required this.minValue,
    required this.maxValue,
    required this.divisions,
    required this.onChanged,
  });

  @override
  State<WeightRuler> createState() => _WeightRulerState();
}

class _WeightRulerState extends State<WeightRuler> {
  late ScrollController _scrollController;
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
    _scrollController = ScrollController(
      initialScrollOffset:
      (widget.initialValue - widget.minValue) * (50.w / (10 / 1)),
    );

    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final double offset = _scrollController.offset;
    final double valuePerPixel =
        (widget.maxValue - widget.minValue) / ((widget.maxValue - widget.minValue) * (50.w / (10 / 1)));
    double newValue = widget.minValue + (offset * valuePerPixel);
    newValue = newValue.clamp(widget.minValue, widget.maxValue);

    if ((newValue - _currentValue).abs() > 0.1) {
      setState(() {
        _currentValue = (newValue / 0.1).roundToDouble() * 0.1;
      });
      widget.onChanged(_currentValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: ((widget.maxValue - widget.minValue) * 10 + 1).toInt(),
            itemBuilder: (context, index) {
              final value = widget.minValue + (index / 10);
              final isMajorTick = index % 10 == 0;
              final isMinorTick = index % 5 == 0 && !isMajorTick;

              return SizedBox(
                width: 5.w,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: isMajorTick ? 30.h : (isMinorTick ? 20.h : 15.h),
                      width: 2.w,
                      color: Colors.grey,
                    ),
                    if (isMajorTick)
                      Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: Text(
                          value.toInt().toString(),
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          Container(
            height: 40.h,
            width: 2.w,
            color: const Color(0xFFFE4A7A),
          ),
        ],
      ),
    );
  }
}
////////////////////////////////////////////////////////
///////////////////////////////////////////////////////


class UnitButton extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const UnitButton({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFE4A7A) : Colors.grey[200],
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Center(
          child: Text(text,
              style: TextStyle(
                  color: selected ? Colors.white : Colors.black,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}


























































// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import '4height_screen.dart';
//
// class WeightScreen extends StatefulWidget {
//   const WeightScreen({super.key});
//
//   @override
//   State<WeightScreen> createState() => _WeightScreenState();
// }
//
// class _WeightScreenState extends State<WeightScreen> {
//   double _currentWeight = 60.0;
//   bool _isKg = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.black, size: 24.w),
//           onPressed: () {},
//         ),
//         actions: [
//           Padding(
//             padding: EdgeInsets.only(right: 16.w),
//             child: Center(
//               child: Text('3/7',
//                   style: TextStyle(color: Colors.grey, fontSize: 16.sp)),
//             ),
//           ),
//         ],
//         title: Center(
//           child: Padding(
//             padding: EdgeInsets.only(right: 48.w),
//             child: LinearProgressIndicator(
//               value: 3 / 7,
//               backgroundColor: Colors.grey[200],
//               valueColor:
//               const AlwaysStoppedAnimation<Color>(Color(0xFFFE4A7A)),
//               minHeight: 8.h,
//               borderRadius: BorderRadius.circular(4.r),
//             ),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 24.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             SizedBox(height: 32.h),
//             Text("What's your weight?",
//                 style: TextStyle(
//                     fontSize: 28.sp,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black)),
//             SizedBox(height: 48.h),
//
//             // Unit Switch
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 _unitButton('kg', _isKg, () {
//                   setState(() => _isKg = true);
//                 }),
//                 SizedBox(width: 16.w),
//                 _unitButton('lb', !_isKg, () {
//                   setState(() => _isKg = false);
//                 }),
//               ],
//             ),
//
//             SizedBox(height: 48.h),
//
//             // Value Display
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.baseline,
//               textBaseline: TextBaseline.alphabetic,
//               children: [
//                 Text(_currentWeight.toStringAsFixed(1),
//                     style: TextStyle(
//                         fontSize: 64.sp,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black)),
//                 SizedBox(width: 8.w),
//                 Text(_isKg ? 'kg' : 'lb',
//                     style: TextStyle(
//                         fontSize: 24.sp,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.grey[600])),
//               ],
//             ),
//
//             SizedBox(height: 48.h),
//
//             // Weight Ruler
//             WeightRuler(
//               initialValue: _currentWeight,
//               minValue: 30,
//               maxValue: 120,
//               divisions: 100,
//               onChanged: (value) {
//                 setState(() => _currentWeight = value);
//               },
//             ),
//
//             const Spacer(),
//
//             // Continue Button
//             Padding(
//               padding: EdgeInsets.only(bottom: 32.h),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 56.h,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // Navigator.push(context,
//                         // MaterialPageRoute(builder: (_) => const HeightScreen()));
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFFE4A7A),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30.r),
//                     ),
//                     padding: EdgeInsets.symmetric(vertical: 16.h),
//                   ),
//                   child: Text('Continue',
//                       style: TextStyle(
//                           fontSize: 18.sp,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white)),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _unitButton(String text, bool selected, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 70.w,
//         height: 40.h,
//         decoration: BoxDecoration(
//           color: selected ? const Color(0xFFFE4A7A) : Colors.grey[200],
//           borderRadius: BorderRadius.circular(20.r),
//         ),
//         child: Center(
//           child: Text(text,
//               style: TextStyle(
//                   color: selected ? Colors.white : Colors.black,
//                   fontSize: 16.sp,
//                   fontWeight: FontWeight.bold)),
//         ),
//       ),
//     );
//   }
// }
//
// ///////////////////////////////////////////////////////////
// ////////////////////////////////////////////////////////
// /////////////////////////////////////////
//
//
//
//
//
//
//
//
//
//
//
// class WeightRuler extends StatefulWidget {
//   final double initialValue;
//   final double minValue;
//   final double maxValue;
//   final int divisions;
//   final ValueChanged<double> onChanged;
//
//   const WeightRuler({
//     super.key,
//     required this.initialValue,
//     required this.minValue,
//     required this.maxValue,
//     required this.divisions,
//     required this.onChanged,
//   });
//
//   @override
//   State<WeightRuler> createState() => _WeightRulerState();
// }
//
// class _WeightRulerState extends State<WeightRuler> {
//   late ScrollController _scrollController;
//   late double _currentValue;
//
//   @override
//   void initState() {
//     super.initState();
//     _currentValue = widget.initialValue;
//     _scrollController = ScrollController(
//       initialScrollOffset:
//       (widget.initialValue - widget.minValue) * (50.w / (10 / 1)), // 10 units per 50.w (5 units per 25.w)
//     );
//
//     _scrollController.addListener(_onScroll);
//   }
//
//   @override
//   void dispose() {
//     _scrollController.removeListener(_onScroll);
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _onScroll() {
//     final double offset = _scrollController.offset;
//     final double valuePerPixel =
//         (widget.maxValue - widget.minValue) / ((widget.maxValue - widget.minValue) * (50.w / (10 / 1)));
//     double newValue = widget.minValue + (offset * valuePerPixel);
//     newValue = newValue.clamp(widget.minValue, widget.maxValue);
//
//     if ((newValue - _currentValue).abs() > 0.1) {
//       // Update only if significant change
//       setState(() {
//         _currentValue = (newValue / 0.1).roundToDouble() * 0.1; // Round to nearest 0.1
//       });
//       widget.onChanged(_currentValue);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 80.h,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           ListView.builder(
//             controller: _scrollController,
//             scrollDirection: Axis.horizontal,
//           itemCount: ((widget.maxValue - widget.minValue) * 10 + 1).toInt(),
//             // 10 units per major tick
//             itemBuilder: (context, index) {
//               final value = widget.minValue + (index / 10);
//               final isMajorTick = index % 10 == 0;
//               final isMinorTick = index % 5 == 0 && !isMajorTick;
//
//               return Container(
//                 width: 5.w, // Spacing between each 0.1 unit mark
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     Container(
//                       height: isMajorTick ? 30.h : (isMinorTick ? 20.h : 15.h),
//                       width: 2.w,
//                       color: Colors.grey,
//                     ),
//                     if (isMajorTick)
//                       Padding(
//                         padding: EdgeInsets.only(top: 8.h),
//                         child: Text(
//                           value.toInt().toString(),
//                           style: TextStyle(fontSize: 14.sp, color: Colors.grey),
//                         ),
//                       ),
//                   ],
//                 ),
//               );
//             },
//           ),
//           Container(
//             height: 40.h,
//             width: 2.w,
//             color: const Color(0xFFFE4A7A),
//           ),
//         ],
//       ),
//     );
//   }
// }
