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
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: SelectableText(
        scramble,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              height: 1.4,
            ),
      ),
    );
  }
}
