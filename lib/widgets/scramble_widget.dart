import 'package:flutter/material.dart';

class ScrambleWidget extends StatelessWidget {
  const ScrambleWidget({
    super.key,
    required this.scramble,
  });

  final String scramble;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Text(
        scramble,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

