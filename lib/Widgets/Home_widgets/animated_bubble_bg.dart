import 'dart:math';
import 'package:flutter/material.dart';

import '../../Screens/home.dart';
import 'bubble_details.dart';


class BubbleBackground extends StatefulWidget {
  final Widget child;
  const BubbleBackground({super.key, required this.child});

  @override
  _BubbleBackgroundState createState() => _BubbleBackgroundState();
}

class _BubbleBackgroundState extends State<BubbleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Bubble> bubbles = [];
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    for (int i = 0; i < 30; i++) {
      bubbles.add(
        Bubble(
          x: random.nextDouble(),
          size: 10 + random.nextDouble() * 25,
          speed: 0.2 + random.nextDouble() * 0.5,
          color: Colors.pinkAccent.withOpacity(0.2 + random.nextDouble() * 0.3),
          y: random.nextDouble(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFDEE9), Color(0xFFF8C8DC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            ...bubbles.map((bubble) {
              double newY = (bubble.y - _controller.value * bubble.speed) % 1;
              return Positioned(
                left: bubble.x * screenWidth,
                top: newY * screenHeight,
                child: Container(
                  height: bubble.size,
                  width: bubble.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: bubble.color,
                  ),
                ),
              );
            }).toList(),
            widget.child,
          ],
        );
      },
    );
  }
}
