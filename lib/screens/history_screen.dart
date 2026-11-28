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

  Future<void> _confirmClearAll(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Semua Riwayat?'),
        content: const Text(
          'Semua catatan waktu dan scramble yang tersimpan akan dihapus secara permanen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Hapus Semua'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onClearAll();
    }
  }

  Future<void> _confirmDeleteSolve(BuildContext context, int index) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Solve Ini?'),
        content: Text(
          'Hapus catatan waktu #${solves.length - index} (${solves[index].formattedTime})?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onDeleteSolve(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  'Riwayat Solve',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                if (solves.isNotEmpty)
                  IconButton(
                    onPressed: () => _confirmClearAll(context),
                    tooltip: 'Hapus Semua Riwayat',
                    icon: const Icon(Icons.delete_sweep, color: Colors.redAccent),
                  ),
              ],
            ),
            const SizedBox(height: 4),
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
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.timer_outlined,
                            size: 64,
                            color: Colors.grey.shade700,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Belum ada data solve.\nMulai timer untuk menambahkan catatan waktu.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: solves.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final solve = solves[index];
                        final number = solves.length - index;
                        return HistoryItem(
                          indexLabel: '#$number',
                          solve: solve,
                          onDelete: () => _confirmDeleteSolve(context, index),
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
