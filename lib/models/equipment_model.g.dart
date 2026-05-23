// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EquipmentModelAdapter extends TypeAdapter<EquipmentModel> {
  @override
  final int typeId = 0;

  @override
  EquipmentModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return EquipmentModel(
      id: fields[0] as String,
      name: fields[1] as String,
      status: fields[2] as EquipmentStatus,
      type: fields[3] as EquipmentType,
      location: fields[4] as String,
      lastUpdated: fields[5] as DateTime,
      statusChangesCount: fields[6] as int? ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, EquipmentModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.location)
      ..writeByte(5)
      ..write(obj.lastUpdated)
      ..writeByte(6)
      ..write(obj.statusChangesCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquipmentModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// EquipmentStatus Adapter
class EquipmentStatusAdapter extends TypeAdapter<EquipmentStatus> {
  @override
  final int typeId = 1;

  @override
  EquipmentStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return EquipmentStatus.available;
      case 1:
        return EquipmentStatus.maintenance;
      case 2:
        return EquipmentStatus.breakdown;
      default:
        return EquipmentStatus.available;
    }
  }

  @override
  void write(BinaryWriter writer, EquipmentStatus obj) {
    switch (obj) {
      case EquipmentStatus.available:
        writer.writeByte(0);
        break;
      case EquipmentStatus.maintenance:
        writer.writeByte(1);
        break;
      case EquipmentStatus.breakdown:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquipmentStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// EquipmentType Adapter
class EquipmentTypeAdapter extends TypeAdapter<EquipmentType> {
  @override
  final int typeId = 2;

  @override
  EquipmentType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return EquipmentType.stsCrane;
      case 1:
        return EquipmentType.rtg;
      case 2:
        return EquipmentType.forklift;
      default:
        return EquipmentType.stsCrane;
    }
  }

  @override
  void write(BinaryWriter writer, EquipmentType obj) {
    switch (obj) {
      case EquipmentType.stsCrane:
        writer.writeByte(0);
        break;
      case EquipmentType.rtg:
        writer.writeByte(1);
        break;
      case EquipmentType.forklift:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EquipmentTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}