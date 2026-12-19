// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/main_shell.dart';
import 'theme/greenblock_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const GreenblockApp());
}

class GreenblockApp extends StatelessWidget {
  const GreenblockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Greenblock',
      debugShowCheckedModeBanner: false,
      theme: GreenblockTheme.light(),
      darkTheme: GreenblockTheme.dark(),
      themeMode: ThemeMode.system,
      home: const MainShell(),
    );
  }
}
