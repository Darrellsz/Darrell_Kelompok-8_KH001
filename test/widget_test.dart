import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:praktikum/l10n/app_localizations.dart';
import 'package:praktikum/models/task.dart';
import 'package:praktikum/providers/task_provider.dart';
import 'package:praktikum/screen/task_list_screen.dart';

void main() {
  testWidgets('AppBar memuat NIM dan checkbox mengubah status',
          (WidgetTester tester) async {
        final provider = TaskProvider();
        provider.seedTasks([
          Task(id: 1, title: 'Tugas - 20250801150', completed: false),
        ]);

        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('id'),
            supportedLocales: const [Locale('id'), Locale('en')],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: AnimatedBuilder(
              animation: provider,
              builder: (_, __) => TaskListScreen(provider: provider),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Manajer Tugas - 20250801150'), findsOneWidget);

        await tester.tap(find.byType(Checkbox));
        await tester.pumpAndSettle();

        expect(provider.tasks.first.completed, isTrue);
      });
}