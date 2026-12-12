import 'package:flutter/material.dart';

import '../services/app_state.dart';
import '../utils/date_format.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  Future<void> _confirmClear(BuildContext context, AppState s) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.t('delete_all_q')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.t('cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(s.t('delete')),
          ),
        ],
      ),
    );
    if (ok == true) s.clearHistory();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(s.t('nav_history')),
        actions: [
          if (s.history.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: s.t('delete_all'),
              onPressed: () => _confirmClear(context, s),
            ),
        ],
      ),
      body: s.history.isEmpty
          ? Center(child: Text(s.t('history_empty')))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: s.history.length,
              itemBuilder: (context, i) {
                final e = s.history[i];
                final time = e.time;
                final stamp = '${formatDate(time, s.dateFmt)} '
                    '${time.hour.toString().padLeft(2, '0')}:'
                    '${time.minute.toString().padLeft(2, '0')}';
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: cs.primaryContainer,
                      child: Icon(e.type.icon, color: cs.primary),
                    ),
                    title: Text(s.t('calc_${e.type.name}')),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.input),
                        Text(
                          e.result,
                          style: TextStyle(
                            color: cs.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(stamp, style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: s.t('delete'),
                      onPressed: () => s.removeHistoryAt(i),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
