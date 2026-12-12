import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/calc_type.dart';
import '../models/history_entry.dart';
import '../services/app_state.dart';
import '../services/date_calc.dart';
import '../utils/constants.dart';
import '../utils/date_format.dart';
import '../widgets/date_field.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, required this.type});

  final CalcType type;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  late final _dates = List.generate(
    widget.type.dateFields,
    (_) => TextEditingController(),
  );
  final _days = TextEditingController();
  late List<String?> _dateErrors = List.filled(_dates.length, null);
  String? _daysError;
  List<String>? _result;

  @override
  void dispose() {
    for (final c in _dates) {
      c.dispose();
    }
    _days.dispose();
    super.dispose();
  }

  void _clear() {
    for (final c in _dates) {
      c.clear();
    }
    _days.clear();
    setState(() {
      _dateErrors = List.filled(_dates.length, null);
      _daysError = null;
      _result = null;
    });
  }

  void _calculate() {
    final s = AppScope.of(context);
    final t = widget.type;
    final today = dateOnly(DateTime.now());

    final errors = List<String?>.filled(_dates.length, null);
    final parsed = <DateTime>[];
    for (var i = 0; i < _dates.length; i++) {
      final text = _dates[i].text.trim();
      final d = text.isEmpty ? null : parseDate(text, s.dateFmt);
      if (text.isEmpty) {
        errors[i] = s.t('err_required');
      } else if (d == null) {
        errors[i] = s.t('err_date');
      } else if (t == CalcType.age && d.isAfter(today)) {
        errors[i] = s.t('err_birth_future');
      } else {
        parsed.add(d);
      }
    }

    var n = 0;
    String? daysError;
    if (t.needsDays) {
      final text = _days.text.trim();
      final v = int.tryParse(text);
      if (text.isEmpty) {
        daysError = s.t('err_required');
      } else if (v == null || v < 0 || v > kMaxDays) {
        daysError = s.t('err_days', {'max': '$kMaxDays'});
      } else {
        n = v;
      }
    }

    if (errors.any((e) => e != null) || daysError != null) {
      setState(() {
        _dateErrors = errors;
        _daysError = daysError;
        _result = null;
      });
      return;
    }

    try {
      final lines = _compute(s, t, parsed, n, today);
      var input = parsed.map((d) => formatDate(d, s.dateFmt)).join(' → ');
      if (t == CalcType.addDays) input += ' + $n';
      if (t == CalcType.subtractDays) input += ' − $n';
      s.addHistory(HistoryEntry(
        type: t,
        time: DateTime.now(),
        input: input,
        result: lines.join('\n'),
      ));
      setState(() {
        _dateErrors = errors;
        _daysError = null;
        _result = lines;
      });
    } on ArgumentError {
      setState(() {
        _dateErrors = errors;
        _daysError = t.needsDays ? s.t('err_range') : null;
        _result = null;
      });
    }
  }

  List<String> _compute(
    AppState s,
    CalcType t,
    List<DateTime> d,
    int n,
    DateTime today,
  ) {
    String ymd(Ymd v) => [
          s.u('year', v.years),
          s.u('month', v.months),
          s.u('day', v.days),
        ].join(', ');
    String fmt(DateTime x) => formatDate(x, s.dateFmt);
    String total(int days) => '${s.t('total')}: ${s.u('day', days)}';

    return switch (t) {
      CalcType.age => [ymd(age(d[0], today)), total(daysBetween(d[0], today))],
      CalcType.difference => [
          ymd(diffYmd(d[0], d[1])),
          total(daysBetween(d[0], d[1]).abs()),
        ],
      CalcType.addDays => ['${s.t('result_date')}: ${fmt(addDays(d[0], n))}'],
      CalcType.subtractDays => [
          '${s.t('result_date')}: ${fmt(subtractDays(d[0], n))}'
        ],
      CalcType.countdown => _countdown(s, countdown(today, d[0])),
      CalcType.daysBetween => () {
          final x = daysBetween(d[0], d[1]).abs();
          return [
            s.t('excl', {'n': s.u('day', x)}),
            s.t('incl', {'n': s.u('day', x + 1)}),
          ];
        }(),
      CalcType.weeks => () {
          final r = weekDiff(d[0], d[1]);
          return [
            '${s.u('week', r.weeks)} ${s.t('and')} ${s.u('day', r.days)}',
          ];
        }(),
      CalcType.months => () {
          final r = monthDiff(d[0], d[1]);
          return [
            '${s.u('month', r.months)} ${s.t('and')} ${s.u('day', r.days)}',
            s.t('real_calendar'),
          ];
        }(),
    };
  }

  List<String> _countdown(
    AppState s,
    ({CountdownStatus status, int days}) c,
  ) {
    final days = {'n': s.u('day', c.days)};
    return switch (c.status) {
      CountdownStatus.upcoming => [s.t('cd_left', days)],
      CountdownStatus.today => [s.t('cd_today')],
      CountdownStatus.passed => [s.t('cd_passed', days)],
    };
  }

  Future<void> _copy() async {
    final s = AppScope.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: _result!.join('\n')));
    messenger.showSnackBar(SnackBar(content: Text(s.t('copied'))));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final t = widget.type;
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final labels = t.dateLabels;
    return Scaffold(
      appBar: AppBar(title: Text(s.t('calc_${t.name}'))),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              s.t('desc_${t.name}'),
              style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    for (var i = 0; i < _dates.length; i++) ...[
                      DateField(
                        controller: _dates[i],
                        label: s.t(labels[i]),
                        errorText: _dateErrors[i],
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (t.needsDays) ...[
                      TextField(
                        controller: _days,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(7),
                        ],
                        decoration: InputDecoration(
                          labelText: s.t('days_label'),
                          errorText: _daysError,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _clear,
                            child: Text(s.t('clear')),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: _calculate,
                            child: Text(s.t('calculate')),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            if (_result != null)
              Card(
                color: cs.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.t('result'), style: tt.labelLarge),
                      const SizedBox(height: 8),
                      for (final line in _result!)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            line,
                            style: tt.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _copy,
                        icon: const Icon(Icons.copy, size: 18),
                        label: Text(s.t('copy_result')),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
