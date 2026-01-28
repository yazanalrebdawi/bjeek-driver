// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_document.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VehicleDocumentAdapter extends TypeAdapter<VehicleDocument> {
  @override
  final int typeId = 1;

  @override
  VehicleDocument read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VehicleDocument(
      documentUrl: fields[0] as String,
      documentType: fields[1] as int,
      vehicleId: fields[2] as String?,
      id: fields[3] as String?,
      documentStatus: fields[4] as String?,
      reason: fields[5] as String?,
      rejectionAttemptCount: fields[6] as int?,
    );
  }

  @override
  void write(BinaryWriter writer, VehicleDocument obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.documentUrl)
      ..writeByte(1)
      ..write(obj.documentType)
      ..writeByte(2)
      ..write(obj.vehicleId)
      ..writeByte(3)
      ..write(obj.id)
      ..writeByte(4)
      ..write(obj.documentStatus)
      ..writeByte(5)
      ..write(obj.reason)
      ..writeByte(6)
      ..write(obj.rejectionAttemptCount);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VehicleDocumentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
