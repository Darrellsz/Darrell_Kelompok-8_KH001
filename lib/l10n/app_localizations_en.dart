// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get taskManager => 'Task Manager';

  @override
  String get addTask => 'Add Task';

  @override
  String get delete => 'Delete';

  @override
  String get completed => 'Completed';

  @override
  String get pending => 'Pending';

  @override
  String get location => 'Location';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enterTask => 'Enter Task';

  @override
  String get getLocation => 'Get Location Coordinates';

  @override
  String get saveTask => 'Save Task';

  @override
  String get taskDetail => 'Task Detail';

  @override
  String get progressSettings => 'Progress & Settings';

  @override
  String get language => 'Language';

  @override
  String get emptyValidation => 'Task title cannot be empty!';

  @override
  String get startApp => 'Enter Application';
}
