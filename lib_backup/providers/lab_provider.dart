import 'package:flutter/foundation.dart';
import '../models/lab_record.dart';

class LabProvider extends ChangeNotifier {
  final List<LabRecord> _records = [];

  List<LabRecord> get records => List.unmodifiable(_records);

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

  void addRecord(LabRecord record) {
    _records.insert(0, record); // terbaru di atas
    notifyListeners();
  }

  // Data dummy untuk grafik
  void seedDummyData() {
    if (_records.isNotEmpty) return;
    final now = DateTime.now();
    const params = ['pH', 'Turbidity', 'Temperature', 'Viscosity'];
    const shifts = ['Shift A', 'Shift B', 'Shift C'];
    for (int i = 0; i < 8; i++) {
      _records.add(LabRecord(
        id: 'REC-${1000 + i}',
        parameter: params[i % params.length],
        value: 80.0 + i * 2.5,
        shift: shifts[i % shifts.length],
        createdAt: now.subtract(Duration(hours: i)),
        operator: 'Operator ${i % 3 + 1}',
      ));
    }
    notifyListeners();
  }
}