// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dragon_type.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DragonTypeAdapter extends TypeAdapter<DragonType> {
  @override
  final int typeId = 1;

  @override
  DragonType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return DragonType.fire;
      case 1:
        return DragonType.ice;
      case 2:
        return DragonType.shadow;
      default:
        return DragonType.fire;
    }
  }

  @override
  void write(BinaryWriter writer, DragonType obj) {
    switch (obj) {
      case DragonType.fire:
        writer.writeByte(0);
        break;
      case DragonType.ice:
        writer.writeByte(1);
        break;
      case DragonType.shadow:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DragonTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
