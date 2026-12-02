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

  // 👇 TAMBAHKAN INI
  Map<String, dynamic> toJson() => {
        'id': id,
        'parameter': parameter,
        'value': value,
        'shift': shift,
        'createdAt': createdAt.toIso8601String(),
        'operator': operator,
      };

  factory LabRecord.fromJson(Map<String, dynamic> json) => LabRecord(
        id: json['id'] as String,
        parameter: json['parameter'] as String,
        value: (json['value'] as num).toDouble(),
        shift: json['shift'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
        operator: json['operator'] as String,
      );
}