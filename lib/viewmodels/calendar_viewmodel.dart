import 'package:device_calendar/device_calendar.dart';
import 'package:flutter/foundation.dart';
import '../models/calendar_event.dart';

class CalendarViewModel extends ChangeNotifier {
  final DeviceCalendarPlugin _plugin = DeviceCalendarPlugin();

  bool _isLoading = false;
  bool _permissionGranted = false;
  bool _permissionPermanentlyDenied = false;
  String? _deviceCalendarId;

  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();

  final Map<DateTime, List<AppCalendarEvent>> _events = {};

  bool get isLoading => _isLoading;
  bool get permissionGranted => _permissionGranted;
  bool get permissionPermanentlyDenied => _permissionPermanentlyDenied;
  DateTime get focusedDay => _focusedDay;
  DateTime get selectedDay => _selectedDay;

  List<AppCalendarEvent> getEventsForDay(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return _events[key] ?? [];
  }

  /// Controlla silenziosamente se il permesso è già stato concesso.
  /// Non mostra nessun popup. Da chiamare in initState.
  Future<void> checkPermissions() async {
    final result = await _plugin.hasPermissions();
    if (result.isSuccess && (result.data ?? false)) {
      _permissionGranted = true;
      _permissionPermanentlyDenied = false;
      await _loadDeviceCalendarId();
      await _fetchEvents();
    }
    notifyListeners();
  }

  /// Richiede esplicitamente il permesso (mostra il popup di sistema).
  /// Da chiamare solo quando l'utente preme "Autorizza".
  Future<void> requestPermissionsAndLoad() async {
    final result = await _plugin.requestPermissions();
    if (result.isSuccess && (result.data ?? false)) {
      _permissionGranted = true;
      _permissionPermanentlyDenied = false;
      await _loadDeviceCalendarId();
      await _fetchEvents();
    } else {
      _permissionGranted = false;
      _permissionPermanentlyDenied = true;
    }
    notifyListeners();
  }

  Future<void> _loadDeviceCalendarId() async {
    final result = await _plugin.retrieveCalendars();
    if (result.isSuccess && (result.data?.isNotEmpty ?? false)) {
      // Preferisce il calendario di default (isDefault)
      final cals = result.data!;
      final def = cals.firstWhere(
        (c) => c.isDefault ?? false,
        orElse: () => cals.first,
      );
      _deviceCalendarId = def.id;
    }
  }

  Future<void> _fetchEvents() async {
    if (_deviceCalendarId == null) return;
    _isLoading = true;
    notifyListeners();

    final now = DateTime.now();
    final result = await _plugin.retrieveEvents(
      _deviceCalendarId!,
      RetrieveEventsParams(
        startDate: now.subtract(const Duration(days: 30)),
        endDate: now.add(const Duration(days: 90)),
      ),
    );

    _events.clear();
    if (result.isSuccess) {
      for (final e in result.data ?? []) {
        if (e.start == null) continue;
        final key = DateTime(e.start!.year, e.start!.month, e.start!.day);
        _events
            .putIfAbsent(key, () => [])
            .add(
              AppCalendarEvent(
                id: e.eventId ?? '',
                title: e.title ?? '',
                description: e.description,
                start: e.start!,
                end: e.end ?? e.start!,
                allDay: e.allDay ?? false,
              ),
            );
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  void selectDay(DateTime selected, DateTime focused) {
    _selectedDay = selected;
    _focusedDay = focused;
    notifyListeners();
  }

  void setFocusedDay(DateTime day) {
    _focusedDay = day;
    notifyListeners();
  }

  Future<bool> addEvent(AppCalendarEvent event) async {
    if (_deviceCalendarId == null) return false;

    final e = Event(_deviceCalendarId!)
      ..title = event.title
      ..description = event.description
      ..start = TZDateTime.from(event.start, local)
      ..end = TZDateTime.from(event.end, local)
      ..allDay = event.allDay;

    final result = await _plugin.createOrUpdateEvent(e);
    if (result?.isSuccess ?? false) {
      await _fetchEvents();
      return true;
    }
    return false;
  }

  Future<bool> deleteEvent(String eventId) async {
    if (_deviceCalendarId == null) return false;
    final result = await _plugin.deleteEvent(_deviceCalendarId!, eventId);
    if (result.isSuccess) {
      await _fetchEvents();
      return true;
    }
    return false;
  }
}
