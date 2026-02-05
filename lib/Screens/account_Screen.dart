import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
      body: Column(
        children: [
          // 🔹 Fixed Header (NO top padding)
          Container(
            padding: EdgeInsets.only(left: 8.w,right: 8.w,top: 33.h),

            height: 80.h, // fixed height like AppBar
            decoration:  BoxDecoration(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(28.w),
              bottomRight: Radius.circular(28.w),
            ),
              // border: Border.all(color: Colors.pinkAccent,width: 1),
              color:Color(0xF4F8C8DC),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: Icon(Icons.access_time,
                      color: Colors.black, size: 22.sp),
                  onPressed: () {},
                ),
                Text(
                  "Account",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 28.sp,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.more_vert,
                      color: Colors.black, size: 22.sp),
                  onPressed: () {},
                ),
              ],
            ),
          ),


          // 🔹 Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 16.h),

                  // Profile Card
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.pinkAccent,width: .5),
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 25.r,
                        backgroundImage: const NetworkImage(
                            "https://randomuser.me/api/portraits/women/65.jpg"),
                      ),
                      title: Text(
                        "Isabella Ainsley",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                        ),
                      ),
                      subtitle: Text(
                        "isabella.ainsley@yourdomain.com",
                        style: TextStyle(fontSize: 12.sp),
                      ),
                      trailing: Icon(Icons.arrow_forward_ios, size: 14.sp),
                      onTap: () {},
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // Menu Items
                  buildMenuItem(Icons.settings, "Preferences"),
                  buildMenuItem(Icons.access_time, "Reminder"),
                  buildMenuItem(Icons.security, "Account & Security"),
                  buildMenuItem(Icons.credit_card, "Payment Methods"),
                  buildMenuItem(Icons.subscriptions, "Billing & Subscriptions"),
                  buildMenuItem(Icons.compare_arrows, "Linked Accounts"),
                  buildMenuItem(Icons.bar_chart, "Data & Analytics"),
                  buildMenuItem(Icons.remove_red_eye, "App Appearance"),
                  buildMenuItem(Icons.help_outline, "Help & Support"),
                  buildMenuItem(Icons.star_border, "Rate us"),

                  SizedBox(height: 8.h),

                  // Logout
                  Padding(
                    padding:  EdgeInsets.only(bottom: 38.h),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: ListTile(
                        leading: Icon(Icons.logout,
                            color: Colors.red, size: 22.sp),
                        title: Text(
                          "Logout",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.sp,
                          ),
                        ),
                        onTap: () {},
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMenuItem(IconData icon, String title) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4.h),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.pinkAccent,width: .5),
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black, size: 22.sp),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 14.sp),
        onTap: () {},
      ),
    );
  }
}





















// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
//
//
// class AccountScreen extends StatelessWidget {
//   const AccountScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.5),
//
//       body: Container(
//         child: Column(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 color:Colors.white,
//               ),
//               child: Row(
//                 children: [
//                   IconButton(
//                     icon: Icon(Icons.access_time, color: Colors.black, size: 22.sp),
//                     onPressed: () {},
//                   ),
//                   Text(
//                     "Account",
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18.sp,
//                     ),
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.more_vert, color: Colors.black, size: 22.sp),
//                     onPressed: () {},
//                   ),
//
//                 ],
//               ),
//             ),
//             SingleChildScrollView(
//
//               padding: EdgeInsets.all(12.w),
//               child: Container(
//               child: Column(
//
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//
//
//                   SizedBox(height: 16.h),
//
//                   // Profile Card
//                   Container(
//                     padding: EdgeInsets.all(12.w),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12.r),
//                     ),
//                     child: ListTile(
//                       leading: CircleAvatar(
//                         radius: 25.r,
//                         backgroundImage: const NetworkImage(
//                             "https://randomuser.me/api/portraits/women/65.jpg"),
//                       ),
//                       title: Text(
//                         "Isabella Ainsley",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 15.sp,
//                         ),
//                       ),
//                       subtitle: Text(
//                         "isabella.ainsley@yourdomain.com",
//                         style: TextStyle(fontSize: 12.sp),
//                       ),
//                       trailing: Icon(Icons.arrow_forward_ios, size: 14.sp),
//                       onTap: () {},
//                     ),
//                   ),
//                   SizedBox(height: 16.h),
//
//                   // Menu Items
//                   buildMenuItem(Icons.settings, "Preferences"),
//                   buildMenuItem(Icons.access_time, "Reminder"),
//                   buildMenuItem(Icons.security, "Account & Security"),
//                   buildMenuItem(Icons.credit_card, "Payment Methods"),
//                   buildMenuItem(Icons.subscriptions, "Billing & Subscriptions"),
//                   buildMenuItem(Icons.compare_arrows, "Linked Accounts"),
//                   buildMenuItem(Icons.bar_chart, "Data & Analytics"),
//                   buildMenuItem(Icons.remove_red_eye, "App Appearance"),
//                   buildMenuItem(Icons.help_outline, "Help & Support"),
//                   buildMenuItem(Icons.star_border, "Rate us"),
//
//                   SizedBox(height: 12.h),
//
//                   // Logout
//                   ListTile(
//                     leading: Icon(Icons.logout, color: Colors.red, size: 22.sp),
//                     title: Text(
//                       "Logout",
//                       style: TextStyle(
//                         color: Colors.red,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 15.sp,
//                       ),
//                     ),
//                     onTap: () {},
//                   )
//                 ],
//               ),)
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildMenuItem(IconData icon, String title) {
//     return Container(
//       margin: EdgeInsets.symmetric(vertical: 4.h),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: ListTile(
//         leading: Icon(icon, color: Colors.black, size: 22.sp),
//         title: Text(
//           title,
//           style: TextStyle(
//             fontWeight: FontWeight.w500,
//             fontSize: 14.sp,
//           ),
//         ),
//         trailing: Icon(Icons.arrow_forward_ios, size: 14.sp),
//         onTap: () {},
//       ),
//     );
//   }
// }
