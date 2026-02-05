import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeightScreen extends StatefulWidget {
  final VoidCallback onContinue;
  const HeightScreen({super.key, required this.onContinue});

  @override
  State<HeightScreen> createState() => _HeightScreenState();
}

class _HeightScreenState extends State<HeightScreen> {
  double _currentHeight = 165.0;
  bool _isCm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w,),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 32.h),
                Text(
                  "How tall are you?",
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 48.h),

                // Unit Switch
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _unitButton('cm', _isCm, () {
                      setState(() => _isCm = true);
                    }),
                    SizedBox(width: 16.w),
                    _unitButton('ft', !_isCm, () {
                      setState(() => _isCm = false);
                    }),
                  ],
                ),
                SizedBox(height: 48.h),

                // Value Display
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      _isCm
                          ? _currentHeight.toStringAsFixed(1)
                          : (_currentHeight / 2.54 / 12).floor().toString() +
                          "'" +
                          ((_currentHeight / 2.54) % 12).round().toString() +
                          '"',
                      style: TextStyle(
                        fontSize: 64.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      _isCm ? 'cm' : 'ft',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 48.h),

                // Height Ruler
                SizedBox(
                  height: 150.h,
                  child: HeightRuler(
                    initialValue: _currentHeight,
                    minValue: 100,
                    maxValue: 220,
                    divisions: 10,
                    isCm: _isCm,
                    onChanged: (value) {
                      setState(() => _currentHeight = value);
                    },
                  ),
                ),
                SizedBox(height: 130.h),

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

                // Continue Button
               // SizedBox(
               //      width: double.infinity,
               //      height: 50.h,
               //      child: ElevatedButton(
               //        style: ElevatedButton.styleFrom(
               //          backgroundColor: Color(0xFFFF7AA7),
               //          shape: RoundedRectangleBorder(
               //            borderRadius: BorderRadius.circular(30.r),
               //          ),
               //        ),
               //        onPressed: widget.onContinue,
               //        child: Text(
               //          "Continue",
               //          style:
               //          TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
               //        ),
               //      ),
               //    ),

                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _unitButton(String text, bool selected, VoidCallback onTap) {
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
          child: Text(
            text,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

/////////////////////////////////////////////////////////////////////////////////

class HeightRuler extends StatefulWidget {
  final double initialValue;
  final double minValue;
  final double maxValue;
  final int divisions;
  final ValueChanged<double> onChanged;
  final bool isCm;

  const HeightRuler({
    super.key,
    required this.initialValue,
    required this.minValue,
    required this.maxValue,
    required this.divisions,
    required this.onChanged,
    required this.isCm,
  });

  @override
  State<HeightRuler> createState() => _HeightRulerState();
}

class _HeightRulerState extends State<HeightRuler> {
  late ScrollController _scrollController;
  late double _currentValue;
  final double unitWidth = 10; // 1 cm = 10 pixels

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController = ScrollController(
        initialScrollOffset:
        (_currentValue - widget.minValue) * unitWidth -
            MediaQuery.of(context).size.width / 2 +
            unitWidth / 2,
      );
      _scrollController.addListener(_onScroll);
      setState(() {});
    });
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      double newValue = widget.minValue +
          (_scrollController.offset +
              MediaQuery.of(context).size.width / 2 -
              unitWidth / 2) /
              unitWidth;

      newValue = newValue.clamp(widget.minValue, widget.maxValue);

      if ((newValue - _currentValue).abs() > 0.05) {
        setState(() {
          _currentValue = (newValue * 10).roundToDouble() / 10;
        });
        widget.onChanged(_currentValue);
      }
    }
  }

  String _toFeet(double cm) {
    double inches = cm / 2.54;
    int feet = inches ~/ 12;
    int inch = (inches % 12).round();
    return "$feet'$inch\"";
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_scrollController == null) return SizedBox.shrink();

    return Stack(
      alignment: Alignment.center,
      children: [
        ListView.builder(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          itemCount: ((widget.maxValue - widget.minValue) * 10 + 1).toInt(),
          itemBuilder: (context, index) {
            double value = widget.minValue + index / 10;
            bool isMajorTick = index % 10 == 0;
            bool isMinorTick = index % 5 == 0 && !isMajorTick;

            String label = widget.isCm ? value.toInt().toString() : _toFeet(value);

            return SizedBox(
              width: unitWidth.w,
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
                      padding: EdgeInsets.only(top: 4.h),
                      child: Text(
                        label,
                        style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        Positioned(
          top: 0,
          bottom: 0,
          left: MediaQuery.of(context).size.width / 2 - 1.w,
          child: Container(
            width: 2.w,
            color: const Color(0xFFFE4A7A),
          ),
        ),
      ],
    );
  }
}
