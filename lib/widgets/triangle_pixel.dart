import 'package:flutter/material.dart';
// import 'dart:math';
// import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class TrianglePixel extends StatelessWidget {
  final double redScale;
  final double greenScale;
  final double blueScale;
  final double maxRadius;
  final bool showBorder;

  const TrianglePixel({
    super.key,
    required this.redScale,
    required this.greenScale,
    required this.blueScale,
    required this.maxRadius,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: maxRadius * 3,
      height: maxRadius * 3,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // --- BOTTOM LEFT (RED) ---
          _buildCircle(
            scale: redScale,
            color: Colors.red,
            offset: const Offset(-65, 80),
          ),

          // --- BOTTOM RIGHT (GREEN) ---
          _buildCircle(
            scale: greenScale,
            color: Colors.green,
            offset: const Offset(65, 80),
          ),

          // --- TOP (BLUE) ---
          _buildCircle(
            scale: blueScale,
            color: Colors.blue,
            offset: const Offset(0, -30),
          ),
        ],
      ),
    );
  }

  Widget _buildCircle({
    required double scale,
    required Color color,
    required Offset offset,
  }) {
    final radius = maxRadius * scale;

    return Transform.translate(
      offset: offset,
      child: Container(
        width: maxRadius * 2, // always max size
        height: maxRadius * 2, // always max size
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: showBorder ? Border.all(color: Colors.white, width: 2) : null,
        ),
        child: Center(
          child: Container(
            width: radius * 2, // scaled color circle
            height: radius * 2,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}
