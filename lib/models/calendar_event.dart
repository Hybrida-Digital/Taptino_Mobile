class AppCalendarEvent {
  final String id;
  final String title;
  final String? description;
  final DateTime start;
  final DateTime end;
  final bool allDay;

  const AppCalendarEvent({
    required this.id,
    required this.title,
    this.description,
    required this.start,
    required this.end,
    this.allDay = false,
  });

  AppCalendarEvent copyWith({
    String? title,
    String? description,
    DateTime? start,
    DateTime? end,
    bool? allDay,
  }) {
    return AppCalendarEvent(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      start: start ?? this.start,
      end: end ?? this.end,
      allDay: allDay ?? this.allDay,
    );
  }
}
