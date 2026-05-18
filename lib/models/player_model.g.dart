// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlayerModelAdapter extends TypeAdapter<_$PlayerModelImpl> {
  @override
  final int typeId = 0;

  @override
  _$PlayerModelImpl read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return _$PlayerModelImpl(
      name: fields[0] as String,
      dragonType: fields[1] as DragonType,
      era: fields[2] as Era,
      age: fields[3] as int,
      lifeStage: fields[4] as LifeStage,
      strength: fields[5] as int,
      stealth: fields[6] as int,
      wisdom: fields[7] as int,
      fear: fields[8] as int,
      hoard: fields[9] as int,
      turnCount: fields[10] as int,
      isAlive: fields[11] as bool,
      causeOfDeath: fields[12] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, _$PlayerModelImpl obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.dragonType)
      ..writeByte(2)
      ..write(obj.era)
      ..writeByte(3)
      ..write(obj.age)
      ..writeByte(4)
      ..write(obj.lifeStage)
      ..writeByte(5)
      ..write(obj.strength)
      ..writeByte(6)
      ..write(obj.stealth)
      ..writeByte(7)
      ..write(obj.wisdom)
      ..writeByte(8)
      ..write(obj.fear)
      ..writeByte(9)
      ..write(obj.hoard)
      ..writeByte(10)
      ..write(obj.turnCount)
      ..writeByte(11)
      ..write(obj.isAlive)
      ..writeByte(12)
      ..write(obj.causeOfDeath);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlayerModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlayerModelImpl _$$PlayerModelImplFromJson(Map<String, dynamic> json) =>
    _$PlayerModelImpl(
      name: json['name'] as String,
      dragonType: $enumDecode(_$DragonTypeEnumMap, json['dragonType']),
      era: $enumDecode(_$EraEnumMap, json['era']),
      age: (json['age'] as num).toInt(),
      lifeStage: $enumDecode(_$LifeStageEnumMap, json['lifeStage']),
      strength: (json['strength'] as num).toInt(),
      stealth: (json['stealth'] as num).toInt(),
      wisdom: (json['wisdom'] as num).toInt(),
      fear: (json['fear'] as num).toInt(),
      hoard: (json['hoard'] as num).toInt(),
      turnCount: (json['turnCount'] as num).toInt(),
      isAlive: json['isAlive'] as bool,
      causeOfDeath: json['causeOfDeath'] as String?,
    );

Map<String, dynamic> _$$PlayerModelImplToJson(_$PlayerModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'dragonType': _$DragonTypeEnumMap[instance.dragonType]!,
      'era': _$EraEnumMap[instance.era]!,
      'age': instance.age,
      'lifeStage': _$LifeStageEnumMap[instance.lifeStage]!,
      'strength': instance.strength,
      'stealth': instance.stealth,
      'wisdom': instance.wisdom,
      'fear': instance.fear,
      'hoard': instance.hoard,
      'turnCount': instance.turnCount,
      'isAlive': instance.isAlive,
      'causeOfDeath': instance.causeOfDeath,
    };

const _$DragonTypeEnumMap = {
  DragonType.fire: 'fire',
  DragonType.ice: 'ice',
  DragonType.shadow: 'shadow',
};

const _$EraEnumMap = {
  Era.medieval: 'medieval',
  Era.industrial: 'industrial',
  Era.modern: 'modern',
};

const _$LifeStageEnumMap = {
  LifeStage.egg: 'egg',
  LifeStage.hatchling: 'hatchling',
  LifeStage.adult: 'adult',
  LifeStage.ancient: 'ancient',
};
