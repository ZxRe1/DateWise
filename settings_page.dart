import 'package:flutter/material.dart';

import '../services/app_state.dart';
import '../utils/date_format.dart';
import '../utils/l10n.dart';
import 'about_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Widget _section(BuildContext context, String title, Widget child) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              SizedBox(width: double.infinity, child: child),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s.t('nav_settings'))),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _section(
            context,
            s.t('language'),
            SegmentedButton<AppLang>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: AppLang.id, label: Text('Indonesia')),
                ButtonSegment(value: AppLang.en, label: Text('English')),
              ],
              selected: {s.lang},
              onSelectionChanged: (v) => s.setLang(v.first),
            ),
          ),
          _section(
            context,
            s.t('theme'),
            SegmentedButton<ThemeMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text(s.t('theme_system')),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text(s.t('theme_light')),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text(s.t('theme_dark')),
                ),
              ],
              selected: {s.themeMode},
              onSelectionChanged: (v) => s.setTheme(v.first),
            ),
          ),
          _section(
            context,
            s.t('date_format'),
            SegmentedButton<DateFmt>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: DateFmt.dmy, label: Text('DD/MM/YYYY')),
                ButtonSegment(value: DateFmt.mdy, label: Text('MM/DD/YYYY')),
              ],
              selected: {s.dateFmt},
              onSelectionChanged: (v) => s.setDateFmt(v.first),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: Text(s.t('about')),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AboutPage()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
