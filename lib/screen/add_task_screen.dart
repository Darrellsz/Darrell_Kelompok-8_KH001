import 'package:flutter/material.dart';
import '../config/nim_config.dart';
import '../l10n/app_localizations.dart';
import '../providers/task_provider.dart';
import '../services/location_service.dart';

class AddTaskScreen extends StatefulWidget {
  final TaskProvider provider;

  const AddTaskScreen({super.key, required this.provider});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _locationService = LocationService();

  double _lat = 0.0;
  double _lng = 0.0;
  bool _loadingLoc = false;

  Future<void> _ambilLokasi() async {
    setState(() => _loadingLoc = true);
    final coords = await _locationService.getCurrentCoordinates();
    if (!mounted) return;
    setState(() {
      _lat = coords['latitude']!;
      _lng = coords['longitude']!;
      _loadingLoc = false;
    });
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    await widget.provider.addTask(_titleCtrl.text.trim(), _lat, _lng);
    if (mounted) Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(NimConfig.formatAppBarTitle(l10n.addTask))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: InputDecoration(
                  labelText: l10n.enterTask,
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? l10n.emptyValidation : null,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _loadingLoc ? null : _ambilLokasi,
                icon: const Icon(Icons.my_location),
                label: Text(l10n.getLocation),
              ),
              const SizedBox(height: 8),
              Text('${l10n.location}: ($_lat, $_lng)'),
              const Spacer(),
              ElevatedButton(
                onPressed: _simpan,
                child: Text(l10n.saveTask),
              ),
            ],
          ),
        ),
      ),
    );
  }
}