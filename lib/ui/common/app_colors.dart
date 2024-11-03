import 'package:flutter/material.dart';

const Color red = Color(0xFF9b1c2e);
const Color black = Colors.black;
const Color white = Colors.white;

Color getColorWithOpacity(Color colors, double val) {
  return colors.withOpacity(val);
}
