import 'package:flutter/material.dart';

enum CalcType {
  age(Icons.person, 1),
  difference(Icons.balance, 2),
  addDays(Icons.add_circle, 1),
  subtractDays(Icons.remove_circle, 1),
  countdown(Icons.timer, 1),
  daysBetween(Icons.calendar_month, 2),
  weeks(Icons.view_week, 2),
  months(Icons.date_range, 2);

  const CalcType(this.icon, this.dateFields);

  final IconData icon;
  final int dateFields;

  bool get needsDays => this == addDays || this == subtractDays;

  /// l10n keys for the date inputs, in order.
  List<String> get dateLabels => dateFields == 2
      ? const ['start_date', 'end_date']
      : [
          this == age
              ? 'birth_date'
              : this == countdown
                  ? 'target_date'
                  : 'start_date'
        ];
}
