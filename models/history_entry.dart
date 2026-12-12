import 'dart:convert';

import 'calc_type.dart';

class HistoryEntry {
  const HistoryEntry({
    required this.type,
    required this.time,
    required this.input,
    required this.result,
  });

  final CalcType type;
  final DateTime time;
  final String input;

  /// shortcut: stored as text in the language used at calculation time, not re-translated later.
  final String result;

  String toRaw() => jsonEncode({
        't': type.name,
        'at': time.toIso8601String(),
        'i': input,
        'r': result,
      });

  static HistoryEntry? tryParse(String raw) {
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      return HistoryEntry(
        type: CalcType.values.byName(j['t'] as String),
        time: DateTime.parse(j['at'] as String),
        input: j['i'] as String,
        result: j['r'] as String,
      );
    } catch (_) {
      return null;
    }
  }
}
