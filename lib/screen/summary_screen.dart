import 'package:flutter/material.dart';
import '../config/nim_config.dart';
import '../l10n/app_localizations.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class SummaryScreen extends StatelessWidget {
  final TaskProvider provider;

  const SummaryScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final counts = Task.countByStatus(provider.tasks);

    return Scaffold(
      appBar: AppBar(
        title: Text(NimConfig.formatAppBarTitle(l10n.progressSettings)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const ListTile(
              leading: Icon(Icons.person),
              title: Text('Mahasiswa - ${NimConfig.nim}'),
              subtitle: Text('Aturan NIM Genap'),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text(
                      '${counts['completed']}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(l10n.completed),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '${counts['pending']}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(l10n.pending),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            ListTile(
              title: Text(l10n.language),
              trailing: DropdownButton<Locale>(
                value: provider.locale,
                items: const [
                  DropdownMenuItem(value: Locale('id'), child: Text('Indonesia')),
                  DropdownMenuItem(value: Locale('en'), child: Text('English')),
                ],
                onChanged: (loc) {
                  if (loc != null) provider.changeLocale(loc);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}