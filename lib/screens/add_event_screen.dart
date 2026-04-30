import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/calendar_event.dart';
import '../theme/app_colors.dart';
import '../viewmodels/calendar_viewmodel.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _startDate = DateTime.now();
  TimeOfDay _startTime = TimeOfDay.now();
  DateTime _endDate = DateTime.now();
  TimeOfDay _endTime = TimeOfDay(
    hour: TimeOfDay.now().hour + 1,
    minute: TimeOfDay.now().minute,
  );
  bool _allDay = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  DateTime _combine(DateTime date, TimeOfDay time) =>
      DateTime(date.year, date.month, date.day, time.hour, time.minute);

  Future<void> _pickDate({required bool isStart}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
        if (_endDate.isBefore(_startDate)) _endDate = _startDate;
      } else {
        _endDate = picked;
      }
    });
  }

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _startTime : _endTime,
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked == null) return;
    setState(() {
      if (isStart)
        _startTime = picked;
      else
        _endTime = picked;
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);

    final start = _allDay
        ? DateTime(_startDate.year, _startDate.month, _startDate.day)
        : _combine(_startDate, _startTime);
    final end = _allDay
        ? DateTime(_endDate.year, _endDate.month, _endDate.day, 23, 59)
        : _combine(_endDate, _endTime);

    final event = AppCalendarEvent(
      id: '',
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      start: start,
      end: end,
      allDay: _allDay,
    );

    final ok = await context.read<CalendarViewModel>().addEvent(event);
    if (!mounted) return;

    setState(() => _isSaving = false);

    if (ok) {
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Errore nel salvataggio dell\'evento')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.darkGray),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Nuovo evento',
          style: TextStyle(
            fontFamily: 'SFProText',
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: AppColors.darkGray,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _isSaving ? null : _save,
            child: _isSaving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'Salva',
                    style: TextStyle(
                      fontFamily: 'SFProText',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: AppColors.primary,
                    ),
                  ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            // Titolo
            _FieldLabel(label: 'Titolo'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _titleController,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Campo obbligatorio' : null,
              decoration: _inputDecoration('es. Sessione di rilassamento'),
              style: const TextStyle(fontFamily: 'SFProText', fontSize: 15),
            ),
            const SizedBox(height: 20),

            // Descrizione
            _FieldLabel(label: 'Descrizione'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: _inputDecoration('Opzionale'),
              style: const TextStyle(fontFamily: 'SFProText', fontSize: 15),
            ),
            const SizedBox(height: 20),

            // Tutto il giorno
            Row(
              children: [
                const Text(
                  'Tutto il giorno',
                  style: TextStyle(
                    fontFamily: 'SFProText',
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                Switch(
                  value: _allDay,
                  activeColor: AppColors.primary,
                  onChanged: (v) => setState(() => _allDay = v),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Data/ora inizio
            _FieldLabel(label: 'Inizio'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _DateChip(
                    label: _fmtDate(_startDate),
                    onTap: () => _pickDate(isStart: true),
                  ),
                ),
                if (!_allDay) ...[
                  const SizedBox(width: 8),
                  _DateChip(
                    label: _startTime.format(context),
                    onTap: () => _pickTime(isStart: true),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),

            // Data/ora fine
            _FieldLabel(label: 'Fine'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _DateChip(
                    label: _fmtDate(_endDate),
                    onTap: () => _pickDate(isStart: false),
                  ),
                ),
                if (!_allDay) ...[
                  const SizedBox(width: 8),
                  _DateChip(
                    label: _endTime.format(context),
                    onTap: () => _pickTime(isStart: false),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(
      fontFamily: 'SFProText',
      color: AppColors.inputHint,
    ),
    filled: true,
    fillColor: AppColors.signupInputFill,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  );

  String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontFamily: 'SFProText',
        fontWeight: FontWeight.w600,
        fontSize: 13,
        color: AppColors.textSubtitle,
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _DateChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.signupInputFill,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontFamily: 'SFProText',
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: AppColors.darkGray,
          ),
        ),
      ),
    );
  }
}
