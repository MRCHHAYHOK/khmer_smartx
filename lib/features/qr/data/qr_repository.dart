import '../models/qr_result.dart';

class QrRepository {
  final List<QrResult> _history = [];

  List<QrResult> get history => List.unmodifiable(_history);

  void add(QrResult result) {
    _history.insert(0, result);
  }

  void clear() {
    _history.clear();
  }
}