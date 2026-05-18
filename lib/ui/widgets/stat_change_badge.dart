import 'package:flutter/material.dart';

class StatChangeBadge extends StatelessWidget {
  const StatChangeBadge({
    super.key,
    required this.label,
    required this.delta,
  });

  final String label;
  final int delta;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
