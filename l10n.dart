enum AppLang { id, en }

// [Indonesia, English]
const _t = <String, List<String>>{
  'tagline': ['Hitung tanggal dengan mudah.', 'Calculate dates with ease.'],
  'home_title': ['Kalkulator Tanggal', 'Date Calculator'],
  'calculators': ['Kalkulator', 'Calculators'],
  'nav_home': ['Beranda', 'Home'],
  'nav_history': ['Riwayat', 'History'],
  'nav_settings': ['Pengaturan', 'Settings'],
  'calc_age': ['Kalkulator Umur', 'Age Calculator'],
  'calc_difference': ['Selisih Tanggal', 'Date Difference'],
  'calc_addDays': ['Tambah Hari', 'Add Days'],
  'calc_subtractDays': ['Kurangi Hari', 'Subtract Days'],
  'calc_countdown': ['Hitung Mundur', 'Countdown'],
  'calc_daysBetween': ['Jumlah Hari', 'Days Between'],
  'calc_weeks': ['Kalkulator Minggu', 'Week Calculator'],
  'calc_months': ['Kalkulator Bulan', 'Month Calculator'],
  'desc_age': ['Umur dari tanggal lahir', 'Age from birth date'],
  'desc_difference': ['Selisih dua tanggal', 'Gap between two dates'],
  'desc_addDays': ['Tanggal ditambah sekian hari', 'Date plus N days'],
  'desc_subtractDays': ['Tanggal dikurangi sekian hari', 'Date minus N days'],
  'desc_countdown': ['Sisa hari ke tanggal target', 'Days left to a target'],
  'desc_daysBetween': ['Jumlah hari antar tanggal', 'Day count between dates'],
  'desc_weeks': ['Selisih dalam minggu', 'Gap in weeks'],
  'desc_months': ['Selisih dalam bulan', 'Gap in months'],
  'birth_date': ['Tanggal lahir', 'Birth date'],
  'start_date': ['Tanggal awal', 'Start date'],
  'end_date': ['Tanggal akhir', 'End date'],
  'target_date': ['Tanggal target', 'Target date'],
  'days_label': ['Jumlah hari', 'Number of days'],
  'pick_date': ['Pilih tanggal', 'Pick date'],
  'calculate': ['Hitung', 'Calculate'],
  'clear': ['Hapus', 'Clear'],
  'copy_result': ['Salin hasil', 'Copy result'],
  'copied': ['Hasil disalin', 'Result copied'],
  'result': ['Hasil', 'Result'],
  'err_required': ['Wajib diisi', 'Required'],
  'err_date': ['Tanggal tidak valid', 'Invalid date'],
  'err_birth_future': [
    'Tanggal lahir tidak boleh di masa depan',
    'Birth date cannot be in the future'
  ],
  'err_days': [
    'Masukkan bilangan bulat 0–{max}',
    'Enter a whole number 0–{max}'
  ],
  'err_range': [
    'Hasil di luar rentang tahun 1–9999',
    'Result is outside years 1–9999'
  ],
  'total': ['Total', 'Total'],
  'and': ['dan', 'and'],
  'result_date': ['Tanggal hasil', 'Result date'],
  'cd_left': ['{n} lagi', '{n} left'],
  'cd_today': ['Hari ini!', 'Today!'],
  'cd_passed': [
    'Tanggal sudah terlewati ({n} yang lalu)',
    'Date has passed ({n} ago)'
  ],
  'excl': [
    'Eksklusif: {n} (tanggal akhir tidak dihitung)',
    'Exclusive: {n} (end date not counted)'
  ],
  'incl': [
    'Inklusif: {n} (kedua tanggal dihitung)',
    'Inclusive: {n} (both dates counted)'
  ],
  'real_calendar': [
    'Berdasarkan kalender sebenarnya',
    'Based on the actual calendar'
  ],
  'history_empty': ['Belum ada riwayat', 'No history yet'],
  'delete_all': ['Hapus semua', 'Delete all'],
  'delete_all_q': ['Hapus semua riwayat?', 'Delete all history?'],
  'delete': ['Hapus', 'Delete'],
  'cancel': ['Batal', 'Cancel'],
  'language': ['Bahasa', 'Language'],
  'theme': ['Tema', 'Theme'],
  'theme_system': ['Sistem', 'System'],
  'theme_light': ['Terang', 'Light'],
  'theme_dark': ['Gelap', 'Dark'],
  'date_format': ['Format tanggal', 'Date format'],
  'about': ['Tentang', 'About'],
  'version': ['Versi', 'Version'],
  'about_text': [
    'DATEWISE menghitung umur, selisih tanggal, dan hitung mundur secara offline.',
    'DATEWISE calculates ages, date gaps and countdowns offline.'
  ],
  'about_info': [
    'Tanpa akun, tanpa internet, semua data hanya ada di perangkatmu.',
    'No account, no internet, all data stays on your device.'
  ],
};

// [Indonesia, English singular, English plural]
const _u = <String, List<String>>{
  'year': ['tahun', 'year', 'years'],
  'month': ['bulan', 'month', 'months'],
  'week': ['minggu', 'week', 'weeks'],
  'day': ['hari', 'day', 'days'],
};

String tr(AppLang l, String key, [Map<String, String> args = const {}]) {
  var s = _t[key]?[l.index] ?? key;
  args.forEach((k, v) => s = s.replaceAll('{$k}', v));
  return s;
}

/// "1 day" / "3 days" / "3 hari".
String unit(AppLang l, String key, int n) {
  final u = _u[key]!;
  final word = l == AppLang.id ? u[0] : (n == 1 ? u[1] : u[2]);
  return '$n $word';
}
