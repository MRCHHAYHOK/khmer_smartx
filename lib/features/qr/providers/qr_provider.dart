import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/qr_repository.dart';
import '../models/qr_result.dart';

final qrRepositoryProvider = Provider<QrRepository>((ref) {
  return QrRepository();
});

final qrHistoryProvider =
    StateNotifierProvider<QrHistoryNotifier, List<QrResult>>((ref) {
  return QrHistoryNotifier(ref.read(qrRepositoryProvider));
});

class QrHistoryNotifier extends StateNotifier<List<QrResult>> {
  final QrRepository repository;

  QrHistoryNotifier(this.repository) : super(repository.history);

  void add(QrResult result) {
    repository.add(result);
    state = repository.history;
  }

  void clear() {
    repository.clear();
    state = [];
  }
}