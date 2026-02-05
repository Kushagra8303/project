import 'package:flutter/material.dart';


// ---------------- First Screen ----------------
class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1500), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AnimatedSheScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Color(0xFFFF7AA7),//(0xFFE76477),
      body: Center(
        child: Text(
          "SHE",
          style: TextStyle(
            color: Colors.white,
            fontSize: 80,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ---------------- Second Screen with Animation ----------------
class AnimatedSheScreen extends StatefulWidget {
  const AnimatedSheScreen({super.key});

  @override
  State<AnimatedSheScreen> createState() => _AnimatedSheScreenState();
}

class _AnimatedSheScreenState extends State<AnimatedSheScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _sLetter;
  late Animation<Offset> _syncWord;
  late Animation<double> _hLetter;
  late Animation<Offset> _healWord;
  late Animation<double> _eLetter;
  late Animation<Offset> _empowerWord;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 6), () {
      Navigator.pushReplacementNamed(context, '/signUp');
      // Navigator.pushnReplacement(context,
      //   MaterialPageRoute(builder: (_) => const FirstScreen()),
      // );
    });

      _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 6),
      );

      _sLetter = CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.166, curve: Curves.easeIn),
      );

      _syncWord = Tween<Offset>(
        begin: const Offset(2, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.166, 0.332, curve: Curves.easeOut),
      ));

      _hLetter = CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.332, 0.498, curve: Curves.easeIn),
      );

      _healWord = Tween<Offset>(
        begin: const Offset(2, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.498, 0.664, curve: Curves.easeOut),
      ));

      _eLetter = CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.664, 0.830, curve: Curves.easeIn),
      );

      _empowerWord = Tween<Offset>(
        begin: const Offset(2, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.830, 1.0, curve: Curves.easeOut),
      ));

      _controller.forward();
    }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFF7AA7), //Color(0xFFE76477),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 45.0),
        child: Center(
          child: Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.bottom,
            columnWidths: const {
              0: IntrinsicColumnWidth(), // letters aligned
              1: FlexColumnWidth(), // words aligned
            },
            children: [
              TableRow(
                children: [
                  FadeTransition(
                    opacity: _sLetter,
                    child:  Text(
                      "S",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 90,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SlideTransition(
                    position: _syncWord,
                    child: const Text(
                      "SYNC",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  FadeTransition(
                    opacity: _hLetter,
                    child: const Text(
                      "H",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 90,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SlideTransition(
                    position: _healWord,
                    child: const Text(
                      "HEAL",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              TableRow(
                children: [
                  FadeTransition(
                    opacity: _eLetter,
                    child: const Text(
                      "E",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 90,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SlideTransition(
                    position: _empowerWord,
                    child: const Text(
                      "EMPOWER",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
