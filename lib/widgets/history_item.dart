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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                indexLabel,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_forever, color: Colors.redAccent),
              ),
            ],
          ),
          Text(
            solve.formattedTime,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: solve.isDNF ? Colors.redAccent : Colors.greenAccent,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            solve.scramble,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade300,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            TimeFormatter.formatTimestamp(solve.timestamp),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade500,
                ),
          ),
        ],
      ),
    );
  }
}

