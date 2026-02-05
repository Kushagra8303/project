import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomPicker extends StatelessWidget {
  final String title;
  final List<int> items;
  final int selectedValue;
  final Function(int) onSelected;

  const CustomPicker({
    super.key,
    required this.title,
    required this.items,
    required this.selectedValue,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500)),
          Expanded(
            child: ListWheelScrollView.useDelegate(
              itemExtent: 50.h,
              physics: const FixedExtentScrollPhysics(),
              perspective: 0.002,
              diameterRatio: 2.0,
              onSelectedItemChanged: (index) => onSelected(items[index]),
              controller: FixedExtentScrollController(
                initialItem: items.indexOf(selectedValue),
              ),
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: items.length,
                builder: (context, index) {
                  final value = items[index];
                  final isSelected = value == selectedValue;
                  return Center(
                    child: Text(
                      value.toString().padLeft(2, '0'),
                      style: TextStyle(
                        fontSize: isSelected ? 22.sp : 18.sp,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? Colors.pink : Colors.black,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
