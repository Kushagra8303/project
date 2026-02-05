import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PeriodFlowRow extends StatelessWidget {
  final DateTime date;
  final Map<DateTime, String> periodFlow;
  final Function(String) onFlowSelected;

  const PeriodFlowRow({
    super.key,
    required this.date,
    required this.periodFlow,
    required this.onFlowSelected,
  });

  @override
  Widget build(BuildContext context) {
    List<String> flows = ["Light", "Medium", "Heavy"];
    Color getColor(String flow) {
      if (flow == "Light") return Colors.green;
      if (flow == "Medium") return Colors.orange;
      return Colors.red;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: flows.map((flow) {
        bool isSelected = periodFlow[date] == flow;
        Color color = getColor(flow);

        return GestureDetector(
          onTap: () => onFlowSelected(flow),
          child: Column(
            children: [
              Icon(Icons.bloodtype, size: 32.sp, color: color),
              SizedBox(height: 4.h),
              Text(
                flow,
                style: TextStyle(
                    color: isSelected ? color : Colors.grey.shade900, fontSize: 12.sp),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
