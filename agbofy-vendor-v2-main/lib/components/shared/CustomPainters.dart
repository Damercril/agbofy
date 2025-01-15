import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:vector_math/vector_math.dart' as vm;

class CirclePainter extends CustomPainter {
  final Color color;
  final double sizeCircle;
  final bool left;

  CirclePainter(
      {required this.color, required this.sizeCircle, this.left = true});

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final w = size.width;
    final radius = sizeCircle;
    Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // left w = 0; w-radius; startAngle=90, endAngle=-180
    // right w=100; w+radius; startAngle= 90, endAngle=180
    double offsetX = left ? -radius : w + radius;
    double sweepAngle = left ? -180 : 180;

    Offset center = Offset(offsetX, h / 2);
    Rect rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawArc(
      rect,
      vm.radians(90),
      vm.radians(sweepAngle),
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return true;
  }
}

/**/
class DashHorizontalPainter extends CustomPainter {
  final Color color;
  final double thickness;
  final double indent;

  DashHorizontalPainter({
    this.color = Colors.black38,
    this.thickness = 3,
    this.indent = 10,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height == 0 ? 20 : size.height;
    final w = size.width;
    Paint paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..style = PaintingStyle.fill;
    List<Offset> offsets = [];
    // debugPrint("w ==> $w");

    for (var i = indent; i < w; i += indent) {
      offsets.add(Offset(i.toDouble(), h / 2));
    }
    canvas.drawPoints(
      ui.PointMode.lines,
      offsets,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return true;
  }
}

class DividerVerticalPainter extends CustomPainter {
  final Color? color;
  final double thickness;
  final double indent;

  DividerVerticalPainter({
    this.color,
    this.thickness = 2,
    this.indent = 10,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final w = size.width;
    Paint paint = Paint()
      ..color = color ?? const Color(0xD9D9D9D9)
      ..strokeWidth = thickness
      ..style = PaintingStyle.fill;
    canvas.drawLine(
      Offset(w / 2, 1),
      Offset(w / 2, h - 1),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return true;
  }
}

/**/
class ProgresPainter extends CustomPainter {
  final Color color;
  final double degreeProgress;
  final Size? sizePainter;

  ProgresPainter(
      {required this.color, required this.degreeProgress, this.sizePainter});

  @override
  void paint(Canvas canvas, Size size) {
    final h = (sizePainter?.height ?? size.height);
    final w = size.width;
    final radius = w / 2;
    final strokeWidth = 7.0;
    Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    Paint paintBackground = Paint()
      ..color = color.withOpacity(.1)
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    Offset center = Offset(w / 2, h / 2);
    Rect rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawArc(
      rect,
      vm.radians(150),
      vm.radians(240),
      false,
      paintBackground,
    );
    canvas.drawArc(
      rect,
      vm.radians(150),
      vm.radians(degreeProgress),
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    return true;
  }
}
