import 'package:flutter/material.dart';

class MoodColors {
  static Color getMoodColor(String mood) {
    switch (mood.toLowerCase()) {
      case 'very good':
        return const Color(0xFF4ade80);
      case 'good':
        return const Color(0xFF86efac);
      case 'okay':
        return const Color(0xFFfacc15);
      case 'bad':
        return const Color(0xFFf97316);
      case 'very bad':
        return Colors.red;
      default:
        return const Color(0xFF4ade80);
    }
  }
}