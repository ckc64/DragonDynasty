import 'package:flutter/material.dart';

class PixelBorderContainer extends StatelessWidget {
  const PixelBorderContainer({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
