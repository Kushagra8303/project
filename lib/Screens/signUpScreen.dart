import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool agreeTerms = false;
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10.h),
                    IconButton(
                      icon:  Icon(Icons.arrow_back,size: 24.sp),
                      onPressed: () {},
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      "Join She Today ✨",
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Sign up to start tracking your cycle today.",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 32.h),

                    // Email Field
                    Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    TextField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email_outlined),
                        hintText: "isabella@gmail.com",
                        hintStyle: TextStyle(color: Colors.black38),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Password Field
                    Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    TextField(
                      obscureText: hidePassword,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                              hidePassword ? Icons.visibility_off : Icons.visibility),
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                        ),
                        hintText: "password",
                        hintStyle: TextStyle(color: Colors.black38),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        filled: true,
                        fillColor: Colors.grey[200],
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // Terms & Conditions Checkbox
                    Row(
                      children: [
                        Checkbox(
                          value: agreeTerms,
                          onChanged: (value) {
                            setState(() {
                              agreeTerms = value ?? false;
                            });
                          },
                          activeColor: Colors.pink,
                        ),
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              text: "I agree to She ",
                              style: TextStyle(color: Colors.black, fontSize: 14.sp),
                              children: [
                                TextSpan(
                                  text: "Terms & Conditions",
                                  style: TextStyle(
                                    color: Colors.pink,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.h),

                    // Sign in link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account? ",
                          style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/signIn');
                          },
                          child: Text(
                            "Sign in",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.pink,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 24.h),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.grey[300],
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Text(
                            "or continue with",
                            style: TextStyle(color: Colors.grey[600], fontSize: 14.sp),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.grey[300],
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // Social Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        socialButton("asset/icon_Image/google.png"),
                        socialButton("asset/icon_Image/fbLogo.png"),
                        socialButton("asset/icon_Image/Xlogo.png"),
                      ],
                    ),

                    SizedBox(height: 40.h),

                    // Sign up button
                    SizedBox(
                      width: double.infinity,
                      height: 40.h,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, "/onboardingFlow");
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFF7AA7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                        child: Text(
                          "Sign up",
                          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold,color: Colors.white),
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 20.w,
            top: 40.h,
            child:
        ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: Material(
            color: Colors.grey[300],
            child: IconButton(onPressed: (){
              Navigator.pushNamed(context, "/wrapper");
            }, icon: Icon(Icons.home,color: Color(0xFFFF7AA7),size: 40.sp,)),
          ),
        ))
      ],
    );
  }

  Widget socialButton(String asset) {
    return Container(
      width: 60.w,
      height: 60.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(
        child: Image.asset(
          asset,
          width: 40.w,
          height: 40.w,
        ),
      ),
    );
  }
}
































// import 'package:flutter/material.dart';
//
// class SignUpScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Container(
//           padding: EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Back Button
//                 Icon(Icons.arrow_back, color: Colors.black),
//
//                 SizedBox(height: 20),
//
//                 // Title
//                 Text.rich(
//                   TextSpan(
//                     children: [
//                       TextSpan(
//                         text: "Join  SHE Today ",
//                         style: TextStyle(
//                           fontSize: 26,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black,
//                         ),
//                       ),
//                       WidgetSpan(
//                         child: Icon(Icons.star, color: Colors.amber, size: 26),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 SizedBox(height: 8),
//
//                 // Subtitle
//                 Text(
//                   "Sign up to start tracking your cycle today.",
//                   style: TextStyle(
//                     fontSize: 16,
//                     color: Colors.grey.shade600,
//                   ),
//                 ),
//
//                 SizedBox(height: 30),
//
//                 // Center aligned content
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     // Email Field
//                     TextField(
//                       decoration: InputDecoration(
//                         prefixIcon: Icon(Icons.email_outlined),
//                         hintText: "Email",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: 16),
//
//                     // Password Field
//                     TextField(
//                       obscureText: true,
//                       decoration: InputDecoration(
//                         prefixIcon: Icon(Icons.lock_outline),
//                         hintText: "Password",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: 20),
//
//                     // Terms & Conditions
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Checkbox(
//                           value: false,
//                           onChanged: (val) {
//                             // Handle checkbox state change
//                           },
//                         ),
//                         Flexible(
//                           child: RichText(
//                             textAlign: TextAlign.center,
//                             text: TextSpan(
//                               text: "I agree to  SHE ",
//                               style: TextStyle(fontSize: 16, color: Colors.black),
//                               children: [
//                                 TextSpan(
//                                   text: "Terms and conditions",
//                                   style: TextStyle(fontSize: 16, color: Colors.pink),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     SizedBox(height: 10),
//
//                     // Sign in option
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text("Already have an account? "),
//                         GestureDetector(
//                           onTap: () {},
//                           child: Text(
//                             "Sign in",
//                             style: TextStyle(
//                                 color: Colors.pink, fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     SizedBox(height: 20),
//
//                     // Divider with text
//                     Row(
//                       children: [
//                         Expanded(child: Divider(color: Colors.grey)),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                           child: Text("or continue with"),
//                         ),
//                         Expanded(child: Divider(color: Colors.grey)),
//                       ],
//                     ),
//
//                     SizedBox(height: 20),
//
//                     // Social Login
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         socialIcon(
//                             "https://upload.wikimedia.org/wikipedia/commons/0/09/Google_icon.png"),
//                         SizedBox(width: 16),
//                         socialIcon(
//                             "https://upload.wikimedia.org/wikipedia/commons/1/1b/Facebook_icon.svg"),
//                         SizedBox(width: 16),
//                         socialIcon(
//                             "https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg"),
//                       ],
//                     ),
//
//                     SizedBox(height: 30),
//
//                     // Sign Up Button
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           padding: EdgeInsets.symmetric(vertical: 10),
//                           backgroundColor: Color(0xFFEB6B83),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(30),
//                           ),
//                         ),
//                         onPressed: () {},
//                         child: Text(
//                           "Sign up",
//                           style: TextStyle(fontSize: 18, color: Colors.white),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget socialIcon(String url) {
//     return Container(
//       height: 50,
//       width: 50,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Center(
//         child: Image.network(url, height: 24, width: 24),
//       ),
//     );
//   }
// }
