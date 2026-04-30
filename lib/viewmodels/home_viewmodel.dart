import 'package:flutter/foundation.dart';
import '../models/taptino_recall.dart';

class HomeViewModel extends ChangeNotifier {
  TaptinoRecall? _recall;
  bool _isLoading = false;

  TaptinoRecall? get recall => _recall;
  bool get isLoading => _isLoading;

  HomeViewModel() {
    _loadMockData();
  }

  void _loadMockData() {
    _isLoading = true;
    notifyListeners();

    // Mock frontend — sostituire con chiamata API
    _recall = const TaptinoRecall(
      title: 'Ritrova la calma e la concentrazione',
      durationMinutes: 20,
      items: [
        TaptinoRecallItem(label: 'Respira', completed: true),
        TaptinoRecallItem(label: 'Osserva', completed: true),
        TaptinoRecallItem(label: 'Tocca', completed: false),
        TaptinoRecallItem(label: 'Ascolta', completed: false),
      ],
    );

    _isLoading = false;
    notifyListeners();
  }
}
