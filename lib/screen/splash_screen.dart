import 'package:flutter/material.dart';
import '../config/nim_config.dart';
import '../l10n/app_localizations.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.assignment_turned_in,
                size: 88,
                color: NimConfig.primaryColor,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.taskManager,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('NIM: ${NimConfig.nim} (Genap)'),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/list'),
                child: Text(l10n.startApp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}