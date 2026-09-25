import 'dart:math';
import 'package:flutter/material.dart';

class FlowerClipper extends CustomClipper<Path> {
  final int petals;     
  final double depth;   

  const FlowerClipper({this.petals = 5, this.depth = 0.12});

  @override
  Path getClip(Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final base = size.shortestSide / 2;
    final path = Path();
    const steps = 360;

    for (int i = 0; i <= steps; i++) {
      final t = 2 * pi * i / steps;
      // + pi/2 ធ្វើឲ្យស្លឹកមួយបែរឡើងលើ
      final r = base * ((1 - depth) + depth * cos(petals * (t + pi / 2)));
      final x = cx + r * cos(t);
      final y = cy + r * sin(t);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant FlowerClipper oldClipper) =>
      oldClipper.petals != petals || oldClipper.depth != depth;
}