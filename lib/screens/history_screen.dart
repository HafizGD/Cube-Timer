import 'package:flutter/material.dart';

import '../models/solve.dart';
import '../widgets/history_item.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
    required this.solves,
    required this.onDeleteSolve,
    required this.onClearAll,
  });

  final List<Solve> solves;
  final ValueChanged<int> onDeleteSolve;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  'History',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: solves.isEmpty ? null : onClearAll,
                  icon: const Icon(Icons.delete_sweep, color: Colors.redAccent),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Total solves: ${solves.length}',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey.shade400),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: solves.isEmpty
                  ? Center(
                      child: Text(
                        'Belum ada data solve.\nMulai timer untuk menambahkan history.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade500,
                        ),
                      ),
                    )
                  : ListView.separated(
                      itemCount: solves.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final solve = solves[index];
                        final number = solves.length - index;
                        return HistoryItem(
                          indexLabel: '#$number',
                          solve: solve,
                          onDelete: () => onDeleteSolve(index),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

