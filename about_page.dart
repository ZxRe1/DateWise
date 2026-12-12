import 'package:flutter/material.dart';

import '../services/app_state.dart';
import '../utils/constants.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(s.t('about'))),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Icon(Icons.calendar_month, size: 72, color: cs.primary),
          const SizedBox(height: 12),
          Text(
            kAppName,
            textAlign: TextAlign.center,
            style: tt.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          Text(
            kAppSubtitle,
            textAlign: TextAlign.center,
            style: tt.titleMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            '${s.t('version')} $kAppVersion',
            textAlign: TextAlign.center,
            style: tt.bodyMedium,
          ),
          const SizedBox(height: 24),
          Text(s.t('about_text'), style: tt.bodyLarge),
          const SizedBox(height: 12),
          Text(s.t('about_info'), style: tt.bodyLarge),
          const SizedBox(height: 12),
          Text(kPackageId, style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
        ],
      ),
    );
  }
}
