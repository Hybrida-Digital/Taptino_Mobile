class TaptinoRecall {
  final String title;
  final int durationMinutes;
  final List<TaptinoRecallItem> items;

  const TaptinoRecall({
    required this.title,
    required this.durationMinutes,
    required this.items,
  });
}

class TaptinoRecallItem {
  final String label;
  final bool completed;

  const TaptinoRecallItem({required this.label, this.completed = false});
}
