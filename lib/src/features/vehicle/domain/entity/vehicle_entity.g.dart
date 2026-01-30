// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VehicleEntityAdapter extends TypeAdapter<VehicleEntity> {
  @override
  final int typeId = 0;

  @override
  VehicleEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VehicleEntity(
      vehicleModelId: fields[0] as String?,
      vehicleTypeId: fields[1] as String?,
      year: fields[2] as String?,
      color: fields[3] as String?,
      vehicleNumber: fields[4] as String?,
      vinNumber: fields[5] as String?,
      isTimaraNumber: fields[6] as String?,
      draftDocuments: (fields[7] as List?)?.cast<VehicleDraftDocument>(),
      vehicleManufacturerId: fields[8] as String?,
      vehicleId: fields[9] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, VehicleEntity obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.vehicleModelId)
      ..writeByte(1)
      ..write(obj.vehicleTypeId)
      ..writeByte(2)
      ..write(obj.year)
      ..writeByte(3)
      ..write(obj.color)
      ..writeByte(4)
      ..write(obj.vehicleNumber)
      ..writeByte(5)
      ..write(obj.vinNumber)
      ..writeByte(6)
      ..write(obj.isTimaraNumber)
      ..writeByte(7)
      ..write(obj.draftDocuments)
      ..writeByte(8)
      ..write(obj.vehicleManufacturerId)
      ..writeByte(9)
      ..write(obj.vehicleId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VehicleEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
