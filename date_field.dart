import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/app_state.dart';
import '../services/date_calc.dart';
import '../utils/date_format.dart';

class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.controller,
    required this.label,
    this.errorText,
  });

  final TextEditingController controller;
  final String label;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return TextField(
      controller: controller,
      keyboardType: TextInputType.datetime,
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9/]')),
        LengthLimitingTextInputFormatter(10),
      ],
      decoration: InputDecoration(
        labelText: label,
        hintText: s.dateFmt == DateFmt.dmy ? 'DD/MM/YYYY' : 'MM/DD/YYYY',
        errorText: errorText,
        border: const OutlineInputBorder(),
        suffixIcon: IconButton(
          icon: const Icon(Icons.calendar_today),
          tooltip: s.t('pick_date'),
          onPressed: () => _pick(context, s),
        ),
      ),
    );
  }

  Future<void> _pick(BuildContext context, AppState s) async {
    final cur = parseDate(controller.text, s.dateFmt);
    final inRange = cur != null && cur.year >= 1000 && cur.year <= 2999;
    final picked = await showDatePicker(
      context: context,
      initialDate: inRange ? DateTime(cur.year, cur.month, cur.day) : DateTime.now(),
      firstDate: DateTime(1000),
      lastDate: DateTime(2999, 12, 31),
    );
    if (picked != null) {
      controller.text = formatDate(dateOnly(picked), s.dateFmt);
    }
  }
}
