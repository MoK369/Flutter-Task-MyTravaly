import 'package:flutter/material.dart';

abstract class AppColors{
  static const Color _blue = Color(0xFF01257d);
  static const Color _lightBlue = Color(0xFF4394d5);
  static const Color _black = Color(0xFF0d0d0f);
  static const Color _white = Colors.white;
  static const Color _gray = Color(0xFFf2f2f2);
  static const Color _lightGray = Color(0xFFf2f6f9);
  static const Color _yellow = Color(0xFFfff03b);

  static Color get blue => _blue;

  static Color get lightBlue => _lightBlue;

  static Color get black => _black;

  static Color get white => _white;
  static Color get gray => _gray;
  static Color get lightGray => _lightGray;
  static Color get yellow => _yellow;
}