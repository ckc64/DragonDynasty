// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'era.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EraAdapter extends TypeAdapter<Era> {
  @override
  final int typeId = 3;

  @override
  Era read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Era.medieval;
      case 1:
        return Era.industrial;
      case 2:
        return Era.modern;
      default:
        return Era.medieval;
    }
  }

  @override
  void write(BinaryWriter writer, Era obj) {
    switch (obj) {
      case Era.medieval:
        writer.writeByte(0);
        break;
      case Era.industrial:
        writer.writeByte(1);
        break;
      case Era.modern:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EraAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
