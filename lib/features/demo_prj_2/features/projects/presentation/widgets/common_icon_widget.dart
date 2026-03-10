import 'package:flutter/material.dart';

Widget commonIcon({
  required IconData icon,
  required Color color,
  double size = 18,
}) =>
    Container(
      height: size * 2,
      width: size * 2,
      decoration: BoxDecoration(
        color: color.withAlpha(40),
        borderRadius: BorderRadius.circular(size * 0.55),
        border: Border.all(
          color: color.withAlpha(80),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withAlpha(60),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          icon,
          size: size,
          color: color,
        ),
      ),
    );
