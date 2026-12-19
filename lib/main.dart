import 'package:flutter/material.dart';

import 'screens/main_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? startupError;
  try {
    await appState.load();
  } catch (e) {
    startupError = e.toString();
  }
  runApp(AeroDiaryApp(startupError: startupError));
}

class AeroDiaryApp extends StatelessWidget {
  final String? startupError;

  const AeroDiaryApp({super.key, this.startupError});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AeroDiary',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: startupError == null
          ? const MainShell()
          : Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    'Could not open the local database.\n\n$startupError',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body,
                  ),
                ),
              ),
            ),
    );
  }
}
