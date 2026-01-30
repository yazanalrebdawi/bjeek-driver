// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_draft_document.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VehicleDraftDocumentAdapter extends TypeAdapter<VehicleDraftDocument> {
  @override
  final int typeId = 3;

  @override
  VehicleDraftDocument read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VehicleDraftDocument(
      documentType: fields[0] as int,
      localPath: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, VehicleDraftDocument obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.documentType)
      ..writeByte(1)
      ..write(obj.localPath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VehicleDraftDocumentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
