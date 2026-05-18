// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'life_stage.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LifeStageAdapter extends TypeAdapter<LifeStage> {
  @override
  final int typeId = 2;

  @override
  LifeStage read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return LifeStage.egg;
      case 1:
        return LifeStage.hatchling;
      case 2:
        return LifeStage.adult;
      case 3:
        return LifeStage.ancient;
      default:
        return LifeStage.egg;
    }
  }

  @override
  void write(BinaryWriter writer, LifeStage obj) {
    switch (obj) {
      case LifeStage.egg:
        writer.writeByte(0);
        break;
      case LifeStage.hatchling:
        writer.writeByte(1);
        break;
      case LifeStage.adult:
        writer.writeByte(2);
        break;
      case LifeStage.ancient:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LifeStageAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
