import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/history_entry.dart';
import '../utils/constants.dart';
import '../utils/date_format.dart';
import '../utils/l10n.dart';

T _byName<T extends Enum>(List<T> values, String? name, T fallback) =>
    values.firstWhere((v) => v.name == name, orElse: () => fallback);

/// Settings + history, persisted with shared_preferences.
class AppState extends ChangeNotifier {
  AppState(this._p)
      : lang = _byName(
          AppLang.values,
          _p.getString('lang'),
          PlatformDispatcher.instance.locale.languageCode == 'id'
              ? AppLang.id
              : AppLang.en,
        ),
        themeMode =
            _byName(ThemeMode.values, _p.getString('theme'), ThemeMode.system),
        dateFmt = _byName(DateFmt.values, _p.getString('datefmt'), DateFmt.dmy),
        history = [
          for (final raw in _p.getStringList('history') ?? const <String>[])
            if (HistoryEntry.tryParse(raw) case final e?) e,
        ];

  final SharedPreferences _p;
  AppLang lang;
  ThemeMode themeMode;
  DateFmt dateFmt;
  final List<HistoryEntry> history;

  String t(String key, [Map<String, String> args = const {}]) =>
      tr(lang, key, args);

  String u(String key, int n) => unit(lang, key, n);

  void setLang(AppLang v) {
    lang = v;
    _p.setString('lang', v.name);
    notifyListeners();
  }

  void setTheme(ThemeMode v) {
    themeMode = v;
    _p.setString('theme', v.name);
    notifyListeners();
  }

  void setDateFmt(DateFmt v) {
    dateFmt = v;
    _p.setString('datefmt', v.name);
    notifyListeners();
  }

  void addHistory(HistoryEntry e) {
    history.insert(0, e);
    if (history.length > kMaxHistory) history.removeLast();
    _saveHistory();
  }

  void removeHistoryAt(int i) {
    history.removeAt(i);
    _saveHistory();
  }

  void clearHistory() {
    history.clear();
    _saveHistory();
  }

  void _saveHistory() {
    _p.setStringList('history', [for (final e in history) e.toRaw()]);
    notifyListeners();
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
      : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
