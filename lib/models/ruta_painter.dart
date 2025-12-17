import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:problema_viajante/models/ciudad.dart';
import 'package:problema_viajante/models/individuo.dart';

class RutaPainter extends CustomPainter {
  final List<Ciudad> ciudades;
  final Individuo mejorIndividuo;

  RutaPainter({required this.ciudades, required this.mejorIndividuo});

  @override
  void paint(Canvas canvas, Size size) {
    final paintCiudad = Paint()
      ..color = Colors.red
      ..strokeWidth = 10.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.fill;

    final paintRuta = Paint()
      ..color = Colors.blueAccent
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final genes = mejorIndividuo.genes;

    for (int i = 0; i < genes.length; i++) {
      final ciudadA = ciudades[genes[i]];

      final ciudadB = ciudades[genes[(i + 1) % genes.length]];

      canvas.drawLine(
        Offset(ciudadA.x, ciudadA.y),
        Offset(ciudadB.x, ciudadB.y),
        paintRuta,
      );
    }

    final puntos = ciudades.map((c) => Offset(c.x, c.y)).toList();

    canvas.drawPoints(PointMode.points, puntos, paintCiudad);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
