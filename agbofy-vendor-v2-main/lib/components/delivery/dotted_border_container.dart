import 'package:flutter/material.dart';

class DottedBorderContainer extends StatelessWidget {
  final Widget child;
  final Color borderColor;

  DottedBorderContainer(
      {required this.child, this.borderColor = Colors.deepOrangeAccent});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DottedBorderPainter(borderColor),
      child: child,
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  final double strokeWidth = 1.0;
  final double gap =
      10.0; // Augmentez ou diminuez cela pour ajuster l'espace entre les tirets
  final Color borderColor;

  DottedBorderPainter(this.borderColor);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = borderColor // Utilisation de la couleur spécifiée
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round; // Bordures arrondies

    // Bord supérieur
    for (double i = 0; i < size.width; i += gap * 2) {
      canvas.drawLine(
        Offset(i, strokeWidth / 2),
        Offset(i + gap, strokeWidth / 2),
        paint,
      );
    }

    // Bord inférieur
    for (double i = 0; i < size.width; i += gap * 2) {
      canvas.drawLine(
        Offset(i, size.height - strokeWidth / 2),
        Offset(i + gap, size.height - strokeWidth / 2),
        paint,
      );
    }

    // Bord gauche
    for (double i = 0; i < size.height; i += gap * 2) {
      canvas.drawLine(
        Offset(strokeWidth / 2, i),
        Offset(strokeWidth / 2, i + gap),
        paint,
      );
    }

    // Bord droit
    for (double i = 0; i < size.height; i += gap * 2) {
      canvas.drawLine(
        Offset(size.width - strokeWidth / 2, i),
        Offset(size.width - strokeWidth / 2, i + gap),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
