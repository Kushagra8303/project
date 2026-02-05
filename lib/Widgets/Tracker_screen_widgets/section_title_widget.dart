import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const SectionTitle({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.black)),
          if (onTap != null)
            GestureDetector(
              onTap: onTap,
              child: Text("Show all",
                  style: TextStyle(fontSize: 14.sp, color: Colors.pinkAccent)),
            )
        ],
      ),
    );
  }
}

