import 'package:flutter/material.dart';



class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // 👈 sab center me
              children: [
                const Text(
                  "SHE",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  "Let’s Get Started!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Let’s dive in into your account",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 30),

                // Google Button
                _socialButton(
                  icon: Icons.g_mobiledata,
                  text: "Continue with Google",
                  BuildContext: context,
                  onTap: () {}, context: context,
                ),
                const SizedBox(height: 12),

                // Facebook Button
                _socialButton(
                  icon: Icons.facebook,
                  text: "Continue with Facebook",
                  BuildContext: context,
                  onTap: () {}, context: context,
                ),
                const SizedBox(height: 12),

                // Apple Button
                _socialButton(
                  icon: Icons.apple,
                  text: "Continue with Apple",
                 BuildContext: context,
                  onTap: () {}, context: context,
                ),

                const SizedBox(height: 40),

                // Sign up button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFEB6B83),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Sign up",
                    style: TextStyle(color:Colors.white,fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),

                // Sign in button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {},
                  child: Text(
                    "Sign in",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.pink.shade400,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Privacy policy",
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(width: 20),
                    Text(
                      "Terms of service",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable social button widget
  static Widget _socialButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    required BuildContext context, required BuildContext BuildContext,
  }) {

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.white,
        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.15),
          child: Row(
            // mainAxisAlignment: MainAxisAlignment.start,
            children: [

              Icon(icon, color: Colors.black),
              const SizedBox(width: 8),
              Center(
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
