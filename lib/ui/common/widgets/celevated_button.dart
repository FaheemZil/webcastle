import 'package:flutter/material.dart';
import 'package:test_perf/ui/common/app_colors.dart';

class CElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? width;

  const CElevatedButton(
      {super.key, required this.text, required this.onPressed, this.width});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 48,
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          gradient: primaryGradient,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(
          child: Text(text,
              style: const TextStyle(
                color: textOnPrimary,
                fontWeight: FontWeight.w600,
              )),
        ),
      ),
    );
  }
}
