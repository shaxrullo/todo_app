import 'package:flutter/material.dart';

class Paint1 extends StatelessWidget {
  const Paint1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque, 
          onTap: () {
            print("Bosildi!");
          },
          child: CustomPaint(
            size: const Size(200, 300), 
            painter: Mypainter(),
            child: const SizedBox(width: 200, height: 300),
          ),
        ),
      ),  
    );
  }
}

class Mypainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.orange
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromLTWH(0, 0, size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}