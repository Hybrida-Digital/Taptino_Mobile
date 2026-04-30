import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../theme/app_colors.dart';
import '../viewmodels/calendar_viewmodel.dart';
import 'add_event_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CalendarViewModel>().checkPermissions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CalendarViewModel>();
    final bottomPadding = MediaQuery.of(context).padding.bottom + 60 + 32;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Row(
              children: [
                const Text(
                  'Calendario',
                  style: TextStyle(
                    fontFamily: 'SFProText',
                    fontWeight: FontWeight.w700,
                    fontSize: 26,
                    color: Colors.black,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ChangeNotifierProvider.value(
                        value: vm,
                        child: const AddEventScreen(),
                      ),
                    ),
                  ),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: AppColors.white,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Calendario
          TableCalendar<dynamic>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: vm.focusedDay,
            selectedDayPredicate: (day) => isSameDay(vm.selectedDay, day),
            onDaySelected: vm.selectDay,
            onPageChanged: vm.setFocusedDay,
            eventLoader: vm.getEventsForDay,
            calendarFormat: CalendarFormat.month,
            headerStyle: const HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(
                fontFamily: 'SFProText',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppColors.primary,
              ),
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: AppColors.primary,
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: AppColors.primary,
              ),
            ),
            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              markerDecoration: BoxDecoration(
                color: AppColors.activityTitle,
                shape: BoxShape.circle,
              ),
              weekendTextStyle: TextStyle(color: AppColors.primary),
            ),
            daysOfWeekStyle: const DaysOfWeekStyle(
              weekendStyle: TextStyle(
                fontFamily: 'SFProText',
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
              weekdayStyle: TextStyle(
                fontFamily: 'SFProText',
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const Divider(height: 1),
          // Lista eventi del giorno selezionato
          Expanded(
            child: vm.isLoading
                ? const Center(child: CircularProgressIndicator())
                : !vm.permissionGranted
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Autorizza l\'accesso al calendario\nper visualizzare gli eventi.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'SFProText',
                            fontSize: 15,
                            color: AppColors.textSubtitle,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: vm.permissionPermanentlyDenied
                              ? () => AppSettings.openAppSettings()
                              : vm.requestPermissionsAndLoad,
                          child: Text(
                            vm.permissionPermanentlyDenied
                                ? 'Apri Impostazioni'
                                : 'Autorizza',
                          ),
                        ),
                      ],
                    ),
                  )
                : _EventList(
                    events: vm.getEventsForDay(vm.selectedDay),
                    onDelete: (id) => vm.deleteEvent(id),
                    bottomPadding: bottomPadding,
                  ),
          ),
        ],
      ),
    );
  }
}

class _EventList extends StatelessWidget {
  final List<dynamic> events;
  final Future<bool> Function(String) onDelete;
  final double bottomPadding;

  const _EventList({
    required this.events,
    required this.onDelete,
    required this.bottomPadding,
  });

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const Center(
        child: Text(
          'Nessun evento per questo giorno',
          style: TextStyle(
            fontFamily: 'SFProText',
            fontSize: 14,
            color: AppColors.textSubtitle,
          ),
        ),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(24, 16, 24, bottomPadding),
      itemCount: events.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final e = events[i];
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.weekPast,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e.title,
                      style: const TextStyle(
                        fontFamily: 'SFProText',
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    if (!e.allDay)
                      Text(
                        '${_fmt(e.start)} – ${_fmt(e.end)}',
                        style: const TextStyle(
                          fontFamily: 'SFProText',
                          fontSize: 12,
                          color: AppColors.textSubtitle,
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.delete_outline,
                  color: AppColors.textSubtitle,
                  size: 20,
                ),
                onPressed: () => onDelete(e.id),
              ),
            ],
          ),
        );
      },
    );
  }

  String _fmt(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
}
