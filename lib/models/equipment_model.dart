import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'equipment_model.g.dart';

// ─────────────────────────────────────────────
//  EQUIPMENT STATUS ENUM
// ─────────────────────────────────────────────
@HiveType(typeId: 1)
enum EquipmentStatus {
  @HiveField(0)
  available,

  @HiveField(1)
  maintenance,

  @HiveField(2)
  breakdown,
}

extension EquipmentStatusExt on EquipmentStatus {
  String get label {
    switch (this) {
      case EquipmentStatus.available:
        return 'Disponible';
      case EquipmentStatus.maintenance:
        return 'En maintenance';
      case EquipmentStatus.breakdown:
        return 'En panne';
    }
  }

  EquipmentStatus get next {
    switch (this) {
      case EquipmentStatus.available:
        return EquipmentStatus.maintenance;
      case EquipmentStatus.maintenance:
        return EquipmentStatus.breakdown;
      case EquipmentStatus.breakdown:
        return EquipmentStatus.available;
    }
  }
}

// ─────────────────────────────────────────────
//  EQUIPMENT TYPE ENUM
// ─────────────────────────────────────────────
@HiveType(typeId: 2)
enum EquipmentType {
  @HiveField(0)
  stsCrane,

  @HiveField(1)
  rtg,

  @HiveField(2)
  forklift,
}

extension EquipmentTypeExt on EquipmentType {
  String get label {
    switch (this) {
      case EquipmentType.stsCrane:
        return 'STS Crane';
      case EquipmentType.rtg:
        return 'RTG';
      case EquipmentType.forklift:
        return 'Forklift';
    }
  }

  String get description {
    switch (this) {
      case EquipmentType.stsCrane:
        return 'Ship-to-Shore Crane';
      case EquipmentType.rtg:
        return 'Rubber Tyred Gantry';
      case EquipmentType.forklift:
        return 'Industrial Forklift';
    }
  }

  IconData get icon {
    switch (this) {
      case EquipmentType.stsCrane:
        return Icons.precision_manufacturing_rounded;
      case EquipmentType.rtg:
        return Icons.view_in_ar_rounded;
      case EquipmentType.forklift:
        return Icons.local_shipping_rounded;
    }
  }
}

// ─────────────────────────────────────────────
//  EQUIPMENT MODEL
// ─────────────────────────────────────────────
@HiveType(typeId: 0)
class EquipmentModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  EquipmentStatus status;

  @HiveField(3)
  final EquipmentType type;

  @HiveField(4)
  final String location;

  @HiveField(5)
  DateTime lastUpdated;

  @HiveField(6)
  int statusChangesCount;

  EquipmentModel({
    required this.id,
    required this.name,
    required this.status,
    required this.type,
    required this.location,
    required this.lastUpdated,
    this.statusChangesCount = 0,
  });

  EquipmentModel copyWith({
    EquipmentStatus? status,
    DateTime? lastUpdated,
    int? statusChangesCount,
  }) {
    return EquipmentModel(
      id: id,
      name: name,
      status: status ?? this.status,
      type: type,
      location: location,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      statusChangesCount: statusChangesCount ?? this.statusChangesCount,
    );
  }
}