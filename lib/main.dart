import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pages/shell.dart';
import 'services/app_state.dart';
import 'utils/constants.dart';

const _blue = Color(0xFF2563EB);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState(await SharedPreferences.getInstance());
  runApp(AppScope(state: state, child: const DatewiseApp()));
}

ThemeData _theme(Brightness b) {
  var scheme = ColorScheme.fromSeed(seedColor: _blue, brightness: b);
  if (b == Brightness.light) scheme = scheme.copyWith(primary: _blue);
  return ThemeData(useMaterial3: true, colorScheme: scheme);
}

class DatewiseApp extends StatelessWidget {
  const DatewiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    return MaterialApp(
      title: kAppName,
      debugShowCheckedModeBanner: false,
      themeMode: s.themeMode,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: const Shell(),
    );
  }
}
