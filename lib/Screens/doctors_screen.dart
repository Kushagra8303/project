import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorsListScreen extends StatefulWidget {
  const DoctorsListScreen({super.key});

  @override
  State<DoctorsListScreen> createState() => _DoctorsListScreenState();
}

class _DoctorsListScreenState extends State<DoctorsListScreen> {
  int? expandedIndex;

  final List<Map<String, dynamic>> doctors = [
    {
      "name": "Dr. Priya Sharma",
      "speciality": "Gynecologist",
      "description":
      "Dr. Priya Sharma has over 10 years of experience specializing in women’s reproductive health, prenatal care, and hormonal therapy.",
      "rating": 4.8
    },
    {
      "name": "Dr. Neha Verma",
      "speciality": "Obstetrician & Fertility Expert",
      "description":
      "Dr. Neha Verma focuses on pregnancy management, fertility treatments, and women’s health counseling.",
      "rating": 4.6
    },
    {
      "name": "Dr. Aditi Singh",
      "speciality": "PCOS & Hormone Specialist",
      "description":
      "Dr. Aditi Singh provides treatment for PCOS, menstrual irregularities, and hormonal balance for women of all ages.",
      "rating": 4.9
    },
  ];

  void _showAppointmentDialog(String doctorName) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
          title: Text(
            "Book Appointment",
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          content: Text(
            "Your appointment request with $doctorName has been submitted successfully.",
            style: TextStyle(fontSize: 14.sp),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK", style: TextStyle(fontSize: 14.sp, color: Colors.pink)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStaticRating(double rating) {
    int fullStars = rating.floor();
    bool halfStar = rating - fullStars >= 0.5;

    return Row(
      children: [
        ...List.generate(fullStars, (index) => Icon(Icons.star_rounded, color: Colors.amber, size: 18.sp)),
        if (halfStar) Icon(Icons.star_half_rounded, color: Colors.amber, size: 18.sp),
        ...List.generate(5 - fullStars - (halfStar ? 1 : 0),
                (index) => Icon(Icons.star_border_rounded, color: Colors.amber, size: 18.sp)),
        SizedBox(width: 4.w),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500, color: Colors.grey.shade700),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Female Specialist Doctors",
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(12.w),
        child: ListView.builder(
          itemCount: doctors.length,
          itemBuilder: (context, index) {
            final doctor = doctors[index];
            final isExpanded = expandedIndex == index;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              margin: EdgeInsets.symmetric(vertical: 8.h),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 6,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: InkWell(
                onTap: () {
                  setState(() {
                    expandedIndex = isExpanded ? null : index;
                  });
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Doctor Basic Info ---
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 28.r,
                          backgroundColor: Colors.pink.shade100,
                          child: Icon(Icons.person, size: 28.sp, color: Colors.pink),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doctor["name"],
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                doctor["speciality"],
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.pink.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.grey,
                          size: 24.sp,
                        )
                      ],
                    ),

                    // --- Expanded Section ---
                    if (isExpanded) ...[
                      SizedBox(height: 10.h),
                      Divider(color: Colors.pink.shade100, thickness: 1),
                      SizedBox(height: 8.h),
                      Text(
                        doctor["description"],
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: Colors.grey.shade800,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 12.h),

                      // --- Rating Display ---
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Rating:",
                            style: TextStyle(
                                fontSize: 14.sp, fontWeight: FontWeight.w500),
                          ),
                          SizedBox(width: 8.w),
                          _buildStaticRating(doctor["rating"]),
                        ],
                      ),
                      SizedBox(height: 14.h),

                      // --- Appointment Button ---
                      SizedBox(
                        width: double.infinity,
                        height: 38.h,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          onPressed: () {
                            _showAppointmentDialog(doctor["name"]);
                          },
                          icon: const Icon(Icons.calendar_month, color: Colors.white),
                          label: Text(
                            "Book Appointment",
                            style: TextStyle(
                                fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
      backgroundColor: Color(0xFFF8C8DC),
    );
  }
}
