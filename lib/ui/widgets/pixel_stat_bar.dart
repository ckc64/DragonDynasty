import 'package:flutter/material.dart';

class PixelStatBar extends StatelessWidget {
  const PixelStatBar({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
