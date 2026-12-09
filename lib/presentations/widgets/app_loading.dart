import 'package:flutter/material.dart';

class AppLoading extends StatelessWidget {
  const AppLoading({
    this.size = 24,
    this.color,
    this.strokeWidth = 2.5,
    super.key,
  });

  final double size;
  final Color? color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: color != null ? AlwaysStoppedAnimation<Color>(color!) : null,
      ),
    );
  }
}
