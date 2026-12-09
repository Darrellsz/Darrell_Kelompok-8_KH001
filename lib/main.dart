import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'config/nim_config.dart';
import 'l10n/app_localizations.dart';
import 'providers/task_provider.dart';
import 'screen/splash_screen.dart';
import 'screen/task_list_screen.dart';

void main() {
  runApp(const PraktikumApp());
}

class PraktikumApp extends StatefulWidget {
  const PraktikumApp({super.key});

  @override
  State<PraktikumApp> createState() => _PraktikumAppState();
}

class _PraktikumAppState extends State<PraktikumApp> {
  final TaskProvider _provider = TaskProvider();
  final GlobalKey<ScaffoldMessengerState> _messengerKey =
  GlobalKey<ScaffoldMessengerState>();

  @override
  void initState() {
    super.initState();
    _provider.addListener(_onProviderChanged);
    _provider.initTasks();
  }

  void _onProviderChanged() {
    final msg = _provider.lastMessage;
    if (msg != null) {
      _messengerKey.currentState?.showSnackBar(SnackBar(content: Text(msg)));
      _provider.clearMessage();
    }
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _provider.removeListener(_onProviderChanged);
    _provider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      scaffoldMessengerKey: _messengerKey,
      debugShowCheckedModeBanner: false,
      locale: _provider.locale,
      supportedLocales: const [Locale('id'), Locale('en')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: _provider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: NimConfig.lightTheme,
      darkTheme: NimConfig.darkTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/list': (_) => TaskListScreen(provider: _provider),
      },
    );
  }
}