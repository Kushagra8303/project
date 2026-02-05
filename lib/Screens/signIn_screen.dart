import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool rememberMe = false;
  bool passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                    "Welcome Back! 👋",
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Access your She account and stay on top of your cycle.",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Text(
                    "Email",
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8.h),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "isabella@gmail.com",
                      hintStyle: TextStyle(color: Colors.black38),
                      prefixIcon: Icon(Icons.email),
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    "Password",
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 8.h),
                  TextField(
                    obscureText: !passwordVisible,
                    decoration: InputDecoration(
                      hintText: "passwaord",
                      hintStyle: TextStyle(color: Colors.black38),
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          passwordVisible ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            passwordVisible = !passwordVisible;
                          });
                        },
                      ),
                      filled: true,
                      fillColor: Colors.grey[200],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: rememberMe,
                            onChanged: (value) {
                              setState(() {
                                rememberMe = value!;
                              });
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                            activeColor: Colors.pink,
                          ),
                          Text(
                            "Remember me",
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: (){},
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(fontSize: 14.sp, color: Colors.pink),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(fontSize: 14.sp),
                        ),
                        GestureDetector(
                          onTap: (){
                            Navigator.pushNamed(context, '/signUp');
                          },
                          child: Text(
                            " Sign up",
                            style: TextStyle(fontSize: 14.sp,color:Colors.pinkAccent),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: [
                      Expanded(child: Divider(thickness: 1, color: Colors.grey[300])),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Text("or continue with", style: TextStyle(fontSize: 12.sp)),
                      ),
                      Expanded(child: Divider(thickness: 1, color: Colors.grey[300])),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      socialButton("asset/icon_Image/google.png"),
                      socialButton("asset/icon_Image/fbLogo.png"),
                      socialButton("asset/icon_Image/Xlogo.png"),

                    ],
                  ),
                  Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 40.h,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFF7AA7),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                      ),
                      child: Text(
                        "Sign in",
                        style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold,color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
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
// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         margin: const EdgeInsets.all(16),
//         padding: const EdgeInsets.all(20),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(25),
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Back button
//               IconButton(
//                 icon: const Icon(Icons.arrow_back),
//                 onPressed: () {},
//               ),
//               const SizedBox(height: 10),
//
//               // Title
//               const Text(
//                 "Welcome Back 👋",
//                 style: TextStyle(
//                   fontSize: 26,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 8),
//
//               const Text(
//                 "Access your SHE account and stay on top of your cycle.",
//                 style: TextStyle(color: Colors.black54, fontSize: 14),
//               ),
//               const SizedBox(height: 25),
//
//               // Email Field
//               TextField(
//                 decoration: InputDecoration(
//                   prefixIcon: const Icon(Icons.email_outlined),
//                   hintText: "Email",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 15),
//
//               // Password Field
//               TextField(
//                 obscureText: true,
//                 decoration: InputDecoration(
//                   prefixIcon: const Icon(Icons.lock_outline),
//                   hintText: "Password",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10),
//
//               // Remember me & Forgot password
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Checkbox(
//                         value: false,
//                         onChanged: (value) {},
//                         activeColor: Colors.pink,
//                       ),
//                       const Text("Remember me"),
//                     ],
//                   ),
//                   TextButton(
//                     onPressed: () {},
//                     child: const Text(
//                       "Forgot Password ?",
//                       style: TextStyle(color: Colors.pink),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//
//               // Sign up text
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: const [
//                   Text("Don’t have an account? "),
//                   Text(
//                     "Sign up",
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.pink,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//
//               // Divider with text
//               Row(
//                 children: const [
//                   Expanded(child: Divider()),
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 8.0),
//                     child: Text("or continue with"),
//                   ),
//                   Expanded(child: Divider()),
//                 ],
//               ),
//               const SizedBox(height: 20),
//
//               // Social Buttons
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   _socialButton("assets/google.png"),
//                   _socialButton("assets/facebook.png"),
//                   _socialButton("assets/apple.png"),
//                 ],
//               ),
//               const SizedBox(height: 25),
//
//               // Sign In Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFEB6B83),
//                     padding: const EdgeInsets.symmetric(vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                   ),
//                   onPressed: () {},
//                   child: const Text(
//                     "Sign in",
//                     style: TextStyle(fontSize: 18, color: Colors.white),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Social login button widget
//   static Widget _socialButton(String assetPath) {
//     return Container(
//       height: 55,
//       width: 55,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(12),
//         color: Colors.white,
//       ),
//       child: Center(
//         child: Image.asset(
//           assetPath,
//           height: 28,
//           width: 28,
//           fit: BoxFit.contain,
//         ),
//       ),
//     );
//   }
// }
