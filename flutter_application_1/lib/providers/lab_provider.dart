import 'package:flutter/foundation.dart';
import '../models/lab_record.dart';
import '../repositories/lab_repository.dart';

class LabProvider extends ChangeNotifier {
  final LabRepository _repository;
  final List<LabRecord> _records = [];
  bool _loading = false;

  LabProvider({LabRepository? repository})
      : _repository = repository ?? LabRepository();

  List<LabRecord> get records => List.unmodifiable(_records);
  bool get loading => _loading;

  int get totalToday {
    final now = DateTime.now();
    return _records
        .where((r) =>
            r.createdAt.year == now.year &&
            r.createdAt.month == now.month &&
            r.createdAt.day == now.day)
        .length;
  }

  double get averageValue {
    if (_records.isEmpty) return 0.0;
    final total = _records.fold<double>(0.0, (sum, r) => sum + r.value);
    return total / _records.length;
  }

  int get anomalyCount => _records.where((r) => r.value > 95).length;

  // --- Dipanggil saat aplikasi start / dashboard dibuka ---
  Future<void> loadRecords() async {
    _loading = true;
    notifyListeners();
    final data = await _repository.loadRecords();
    _records
      ..clear()
      ..addAll(data);
    _loading = false;
    notifyListeners();
  }

  // --- Tambah record + langsung simpan ke file ---
  Future<void> addRecord(LabRecord record) async {
    _records.insert(0, record);
    notifyListeners();
    await _repository.saveRecords(_records);
  }
}