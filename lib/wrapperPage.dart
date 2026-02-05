import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import 'Screens/account_Screen.dart';
import 'Screens/articles_screeen.dart';
import 'Screens/calender_Screen.dart';
import 'Screens/chatbot_scren.dart';
import 'Screens/home.dart';
import 'Screens/track_screen.dart';

class WrapperPage extends StatefulWidget {
  @override
  _WrapperPageState createState() => _WrapperPageState();
}

class _WrapperPageState extends State<WrapperPage> {
  int _selectedIndex = 0;
  bool _isTapped = false; // 👈 yeh state manage karega

  final List<Widget> _screens = [
    HomeScreen(),
    EditPeriodScreen(),
    PeriodTrackerScreen(),
    ArticlesScreen(),
  AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          extendBody: true,
          body: _screens[_selectedIndex],
          bottomNavigationBar: CurvedNavigationBar(
            index: _selectedIndex,
            height: 60,
            backgroundColor: Color(0xFFF8C8DC).withAlpha(200).withOpacity(.7),//Colors.transparent,
            color: Colors.white,
            buttonBackgroundColor: Colors.white,
            animationCurve: Curves.easeInOut,
            animationDuration: const Duration(milliseconds: 400),
            items: [
              Icon(Icons.home,
                  size: 40,
                  color: _selectedIndex == 0 ? Colors.pink : Colors.grey),
              Icon(Icons.calendar_today,
                  size: 40,
                  color: _selectedIndex == 1 ? Colors.pink : Colors.grey),
              Icon(Icons.show_chart,
                  size: 40,
                  color: _selectedIndex == 2 ? Colors.pink : Colors.grey),
              Icon(Icons.article,
                  size: 40,
                  color: _selectedIndex == 3 ? Colors.pink : Colors.grey),
              Icon(Icons.person,
                  size: 40,
                  color: _selectedIndex == 4 ? Colors.pink : Colors.grey),
            ],
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
        ),

        // ✅ Floating Button with Tap Animation
        // 1️⃣ WrapperPage

        // ✅ Floating Bot
        Positioned(
          bottom: 85,
          right: 55,
          child: GestureDetector(
            onTapDown: (_) => setState(() => _isTapped = true),
            onTapUp: (_) {
              setState(() => _isTapped = false);
              Navigator.of(context).push(PageRouteBuilder(
                opaque: false,
                transitionDuration: Duration(milliseconds: 800),
                pageBuilder: (context, animation, secondaryAnimation) {
                  return FadeTransition(
                    opacity: animation,
                    child: ChatBotOverlay(),
                  );
                },
              ));
            },
            onTapCancel: () => setState(() => _isTapped = false),
            child: AnimatedScale(
              scale: _isTapped ? 0.85 : 1.0,
              duration: Duration(milliseconds: 150),
              curve: Curves.easeInOut,
              child: ClipRRect(

                borderRadius: BorderRadius.circular(60), // makes hitbox circular
                child: SizedBox(

                  width: 80,
                  height: 120,
                  child: Image.asset(
                    "asset/icon_Image/bot_Image.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ),








        // Positioned(
        //   bottom: 85,
        //   right: 40,
        //   child: GestureDetector(
        //     onTapDown: (_) => setState(() => _isTapped = true),
        //     onTapUp: (_) {
        //       setState(() => _isTapped = false);
        //
        //       Navigator.of(context).push(PageRouteBuilder(
        //         opaque: false,
        //         transitionDuration: Duration(milliseconds: 800),
        //         pageBuilder: (context, animation, secondaryAnimation) {
        //           return FadeTransition(
        //             opacity: animation,
        //             child: ChatBotOverlay(),
        //           );
        //         },
        //       ));
        //     },
        //     onTapCancel: () => setState(() => _isTapped = false),
        //     child: AnimatedScale(
        //       scale: _isTapped ? 0.85 : 1.0,
        //       duration: Duration(milliseconds: 150),
        //       curve: Curves.easeInOut,
        //       child: Hero(
        //         tag: 'botHero',
        //         child: Image.asset(
        //           "asset/icon_Image/bot_Image.png",
        //           height: 120,
        //         ),
        //       ),
        //     ),
        //   ),
        // ),





        // ✅ Shadow ke liye container
        Positioned(
          bottom: 90,
          right: 78,
          child: Material(
            elevation: 3,
            shadowColor: Colors.black.withOpacity(.8),
            color: Colors.transparent,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
            child: Container(
              height: 10,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        )
      ],
    );
  }
}






class ChatBotHeroScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54, // semi-transparent
      body: Center(
        child: Hero(
          tag: 'botHero', // must match
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            height: MediaQuery.of(context).size.height * 0.8,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
            ),
            child: ChatBotScreen(), // tumhara actual chatbot UI
          ),
        ),
      ),
    );
  }
}











class ChatBotOverlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54, // semi-transparent
      body: Stack(
        children: [
          // Tap outside to close
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(color: Colors.transparent),
          ),

          // Hero expanding container
          Center(
            child: Hero(
              tag: 'botHero',
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: MediaQuery.of(context).size.height * 0.8,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: ChatBotScreen(), // Actual chatbot UI
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


























// import 'package:flutter/material.dart';
// import 'package:curved_navigation_bar/curved_navigation_bar.dart';
//
// import 'articles_screeen.dart';
// import 'calender_Screen.dart';
// import 'home.dart';
// import 'track_screen.dart';
//
// class WrapperPage extends StatefulWidget {
//   @override
//   _WrapperPageState createState() => _WrapperPageState();
// }
//
// class _WrapperPageState extends State<WrapperPage> {
//   int _selectedIndex = 0;
//
//   final List<Widget> _screens = [
//     HomeScreen(),
//     EditPeriodScreen(),
//     PeriodTrackerScreen(),
//     ArticlesScreen(),
//     Center(child: Text("Account Screen")),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Scaffold(
//           extendBody: true,
//           body: _screens[_selectedIndex],
//           bottomNavigationBar: CurvedNavigationBar(
//             index: _selectedIndex,
//             height: 60,
//             backgroundColor: Colors.transparent,
//             color: Colors.white, // ✅ curve white ho gaya
//             buttonBackgroundColor: Colors.white,
//             animationCurve: Curves.easeInOut,
//             animationDuration: const Duration(milliseconds: 400),
//             items: [
//               Icon(Icons.home,
//                   size: 40,
//                   color: _selectedIndex == 0 ? Colors.pink : Colors.grey),
//               Icon(Icons.calendar_today,
//                   size: 40,
//                   color: _selectedIndex == 1 ? Colors.pink : Colors.grey),
//               Icon(Icons.show_chart,
//                   size: 40,
//                   color: _selectedIndex == 2 ? Colors.pink : Colors.grey),
//               Icon(Icons.article,
//                   size: 40,
//                   color: _selectedIndex == 3 ? Colors.pink : Colors.grey),
//               Icon(Icons.person,
//                   size: 40,
//                   color: _selectedIndex == 4 ? Colors.pink : Colors.grey),
//             ],
//             onTap: (index) {
//               setState(() {
//                 _selectedIndex = index;
//               });
//             },
//           ),
//         ),
//
//         // ✅ Floating Button with InkWell wrapped inside Material
//         Positioned(
//           bottom: 65,
//           right: 10,
//           child: GestureDetector(
//             onTap: () {
//               // 👇 Yaha apna function call karo
//               print("Bot image tapped!");
//             },
//             child: Image.asset(
//
//               "asset/icon_Image/bot_Image.png",
//               height: 120,
//
//             ),
//           ),
//         ),
//
//         // ✅ Shadow ke liye container
//         Positioned(
//           bottom: 75,
//           right: 50,
//           child: Material(
//             elevation: 3,
//             shadowColor: Colors.black.withOpacity(.8),
//             color: Colors.transparent,
//             borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(10),
//               bottomRight: Radius.circular(10),
//             ),
//             child: Container(
//               height: 10,
//               width: 40,
//               decoration: BoxDecoration(
//                 color: Colors.transparent,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//             ),
//           ),
//         )
//       ],
//     );
//   }
// }
//
//

























// import 'package:flutter/material.dart';
// import 'package:she/track_screen.dart';
//
// import 'articles_screeen.dart';
// import 'calender_Screen.dart';
// import 'home.dart';
//
// class WrapperPage extends StatefulWidget {
//   @override
//   _WrapperPageState createState() => _WrapperPageState();
// }
//
// class _WrapperPageState extends State<WrapperPage> {
//   int _selectedIndex = 0;
//
//   final List<Widget> _screens = [
//     HomeScreen(),
//     EditPeriodScreen(),
//     PeriodTrackerScreen(),
//     ArticlesScreen(),
//     Center(child: Text("Account Screen")),
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         selectedItemColor: Colors.pink,
//         unselectedItemColor: Colors.grey,
//         showUnselectedLabels: true,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             activeIcon: Icon(Icons.home, color: Colors.pink),
//             label: "Home",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_today_outlined),
//             activeIcon: Icon(Icons.calendar_today, color: Colors.pink),
//             label: "Calendar",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.show_chart_outlined),
//             activeIcon: Icon(Icons.show_chart, color: Colors.pink),
//             label: "Tracker",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.article_outlined),
//             activeIcon: Icon(Icons.article, color: Colors.pink),
//             label: "Articles",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             activeIcon: Icon(Icons.person, color: Colors.pink),
//             label: "Account",
//           ),
//         ],
//       ),
//     );
//   }
// }
