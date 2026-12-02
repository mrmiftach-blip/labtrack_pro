class LabRecord {
  final String id;
  final String parameter;
  final double value;
  final String shift;
  final DateTime createdAt;
  final String operator;

  LabRecord({
    required this.id,
    required this.parameter,
    required this.value,
    required this.shift,
    required this.createdAt,
    required this.operator,
  });
}