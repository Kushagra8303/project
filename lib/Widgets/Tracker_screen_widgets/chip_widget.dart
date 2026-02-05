import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChipWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Set<String> selectedChips;

  const ChipWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.selectedChips,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedChips.contains(label);

    return GestureDetector(
      onTap: () {
        if (isSelected) {
          selectedChips.remove(label);
        } else {
          selectedChips.add(label);
        }
        (context as Element).markNeedsBuild();
      },
      child: Container(
        width: 70.w,
        constraints: BoxConstraints(
          minHeight: 90.h,
          maxHeight: 100.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                CircleAvatar(
                  radius: 26.r,
                  backgroundColor:
                  isSelected ? color.withOpacity(0.2) : Colors.white,
                  child: Icon(icon, color: color, size: 26.r),
                ),
                if (isSelected)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: CircleAvatar(
                      radius: 10.r,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.check, size: 14.r, color: Colors.white),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 6.h),
            SizedBox(
              height: 30.h,
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? color : Colors.black,
                  fontSize: 12.sp,
                ),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}













// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class ChipWidget extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final Color color;
//   final Set<String> selectedChips;
//
//   const ChipWidget({
//     super.key,
//     required this.icon,
//     required this.label,
//     required this.color,
//     required this.selectedChips,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isSelected = selectedChips.contains(label);
//
//     return  GestureDetector(
//       onTap: () {
//         if (isSelected) {
//           selectedChips.remove(label);
//         } else {
//           selectedChips.add(label);
//         }
//         (context as Element).markNeedsBuild();
//       },
//       child: SizedBox(
//         width: 70.w, // limit width if inside Row
//         child: Column(
//           mainAxisSize: MainAxisSize.min, // important to avoid stretching
//           children: [
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 CircleAvatar(
//                   radius: 26.r,
//                   backgroundColor:
//                   isSelected ? color.withOpacity(0.2) : Colors.white,
//                   child: Icon(icon, color: color, size: 26.r),
//                 ),
//                 if (isSelected)
//                   Positioned(
//                     right: 0,
//                     bottom: 0,
//                     child: CircleAvatar(
//                       radius: 10.r,
//                       backgroundColor: Colors.green,
//                       child: Icon(Icons.check, size: 14.r, color: Colors.white),
//                     ),
//                   ),
//               ],
//             ),
//             SizedBox(height: 6.h),
//             Flexible(
//               child: Text(
//                 label,
//                 style: TextStyle(
//                     color: isSelected ? color : Colors.black, fontSize: 12.sp),
//                 textAlign: TextAlign.center,
//                 overflow: TextOverflow.ellipsis, // prevents overflow
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//
//   }
// }
