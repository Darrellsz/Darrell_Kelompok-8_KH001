import 'package:flutter/material.dart';
import '../config/nim_config.dart';
import '../l10n/app_localizations.dart';
import '../models/task.dart';
import '../providers/task_provider.dart';

class TaskDetailScreen extends StatefulWidget {
  final Task task;
  final TaskProvider provider;

  const TaskDetailScreen({
    super.key,
    required this.task,
    required this.provider,
  });

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(NimConfig.formatAppBarTitle(l10n.taskDetail))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.task.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  '${l10n.location}: ${widget.task.latitude}, ${widget.task.longitude}',
                ),
                const SizedBox(height: 8),
                Text(
                  'Status: ${widget.task.completed ? l10n.completed : l10n.pending}',
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    await widget.provider.toggleTaskStatus(widget.task);
                    if (mounted) setState(() {});
                  },
                  child: Text(widget.task.completed ? l10n.pending : l10n.completed),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}