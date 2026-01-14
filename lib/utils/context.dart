import 'package:flutter/material.dart';

extension ThemeContext on BuildContext {  
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}