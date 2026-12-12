import 'package:flutter/material.dart';

import '../models/calc_type.dart';
import '../services/app_state.dart';
import '../utils/constants.dart';
import '../widgets/calc_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.6).toDouble();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(children: [
                    TextSpan(text: 'DATE', style: TextStyle(color: cs.primary)),
                    TextSpan(text: 'WISE', style: TextStyle(color: cs.onSurface)),
                  ]),
                  style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
                ),
              ),
              Icon(Icons.calendar_month, size: 36, color: cs.primary),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            s.t('home_title'),
            style: tt.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: cs.primary,
            ),
          ),
          Text(
            s.t('tagline'),
            style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.grid_view_rounded, color: cs.primary),
                    const SizedBox(width: 8),
                    Text(
                      s.t('calculators'),
                      style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 120 * scale,
                  ),
                  children: [
                    for (final t in CalcType.values) CalcTile(type: t),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              '$kAppName — v$kAppVersion',
              style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
