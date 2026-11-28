import 'package:flutter/material.dart';

import '../models/solve.dart';
import '../utils/time_formatter.dart';

class HistoryItem extends StatelessWidget {
  const HistoryItem({
    super.key,
    required this.indexLabel,
    required this.solve,
    required this.onDelete,
  });

  final String indexLabel;
  final Solve solve;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF161616),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                indexLabel,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: onDelete,
                tooltip: 'Hapus solve',
                icon: const Icon(
                  Icons.delete_outline,
                  color: Colors.redAccent,
                  size: 20,
                ),
                splashRadius: 18,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            solve.formattedTime,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: solve.isDNF ? Colors.redAccent : Colors.tealAccent,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          SelectableText(
            solve.scramble,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade300,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            TimeFormatter.formatTimestamp(solve.timestamp),
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade600,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
