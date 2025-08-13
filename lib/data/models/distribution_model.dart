class DistributionModel {
  final int id;
  final int distributionId;
  final int? childId;
  final String familyName;
  final String programName;
  final String aidType;
  final DateTime date;
  final bool isDelivered;
  final double? value;
  final bool? isReceived;
  final String? receivedBy;
  final DateTime? receivedAt;
  final int? shopId;
  final DateTime? startDate;
  final DateTime? endDate;

  DistributionModel({
    required this.id,
    required this.distributionId,
    this.childId,
    required this.familyName,
    required this.programName,
    required this.aidType,
    required this.date,
    required this.isDelivered,
    this.value,
    this.isReceived,
    this.receivedBy,
    this.receivedAt,
    this.shopId,
    this.startDate,
    this.endDate,
  });

  factory DistributionModel.fromJson(Map<String, dynamic> json) {
    return DistributionModel(
      id: json['id'] as int,
      distributionId: json['distribution_id'] as int,
      childId: json['child_id'] as int?,
      familyName: json['family_name'] as String,
      programName: json['program_name'] as String,
      aidType: json['aid_type'] as String,
      date: DateTime.parse(json['date'] as String),
      isDelivered: json['is_delivered'] as bool,
      value: json['value']?.toDouble(),
      isReceived: json['is_received'] as bool?,
      receivedBy: json['received_by'] as String?,
      receivedAt: json['received_at'] != null
          ? DateTime.parse(json['received_at'] as String)
          : null,
      shopId: json['shop_id'] as int?,
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'] as String)
          : null,
      endDate: json['end_date'] != null
          ? DateTime.parse(json['end_date'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'distribution_id': distributionId,
      'child_id': childId,
      'family_name': familyName,
      'program_name': programName,
      'aid_type': aidType,
      'date': date.toIso8601String(),
      'is_delivered': isDelivered,
      'value': value,
      'is_received': isReceived,
      'received_by': receivedBy,
      'received_at': receivedAt?.toIso8601String(),
      'shop_id': shopId,
      'start_date': startDate?.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
    };
  }

  DistributionModel copyWith({
    int? id,
    int? distributionId,
    int? childId,
    String? familyName,
    String? programName,
    String? aidType,
    DateTime? date,
    bool? isDelivered,
    double? value,
    bool? isReceived,
    String? receivedBy,
    DateTime? receivedAt,
    int? shopId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return DistributionModel(
      id: id ?? this.id,
      distributionId: distributionId ?? this.distributionId,
      childId: childId ?? this.childId,
      familyName: familyName ?? this.familyName,
      programName: programName ?? this.programName,
      aidType: aidType ?? this.aidType,
      date: date ?? this.date,
      isDelivered: isDelivered ?? this.isDelivered,
      value: value ?? this.value,
      isReceived: isReceived ?? this.isReceived,
      receivedBy: receivedBy ?? this.receivedBy,
      receivedAt: receivedAt ?? this.receivedAt,
      shopId: shopId ?? this.shopId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  String toString() {
    return 'DistributionModel('
        'id: $id, '
        'distributionId: $distributionId, '
        'childId: $childId, '
        'familyName: $familyName, '
        'programName: $programName, '
        'aidType: $aidType, '
        'date: $date, '
        'isDelivered: $isDelivered, '
        'value: $value, '
        'isReceived: $isReceived, '
        'receivedBy: $receivedBy, '
        'receivedAt: $receivedAt, '
        'shopId: $shopId, '
        'startDate: $startDate, '
        'endDate: $endDate)';
  }
}