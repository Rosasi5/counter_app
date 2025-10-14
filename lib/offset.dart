import 'package:flutter/material.dart';

/*
class CustomOffsetDemo extends StatelessWidget {
  const CustomOffsetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(//custom paint widget is used to draw custom shapes and graphics
      size: const Size(300, 300), // Canvas size
      painter: OffsetPainter(),
    );
  }
}

class OffsetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Simulated parent offset from screen origin
    final Offset parentOffset = const Offset(50, 70);

    // Simulated child offset relative to parent
    final Offset childOffset = const Offset(80, 160);

    // Actual position of the parent on screen
    canvas.drawRect(
      parentOffset & const Size(80, 60),
      Paint()..color = Colors.amber,
    );

    // Actual position of the child (relative to parent)
    canvas.drawRect(
      (parentOffset + childOffset) & const Size(70, 40),
      Paint()..color = Colors.red,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;//this is used to determine whether the CustomPainter needs to be redrawn if any of its properties change so that the paint method is called again
}
 */
