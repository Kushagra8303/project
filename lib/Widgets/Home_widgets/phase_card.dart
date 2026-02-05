import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhaseCard extends StatelessWidget {
  final String phaseNo;
  final String title;
  final Color color;
  final String imageUrl;

  const PhaseCard({
    required this.phaseNo,
    required this.title,
    required this.color,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQueryData.fromWindow(WidgetsBinding.instance.window).size.width;
    final bool isTablet = screenWidth > 600;

    return Container(
      width: isTablet?240.w:180.w,
      height:isTablet?260.h: 170.h,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              phaseNo,
              style: TextStyle(color: Colors.white, fontSize:isTablet?22.sp: 14.sp, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 8.h),
          Image.asset(imageUrl, height:isTablet? 140.h: 90.h, fit: BoxFit.contain),
          SizedBox(height: 8.h),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: isTablet?20.sp:14.sp),
          ),
        ],
      ),
    );
  }
}
