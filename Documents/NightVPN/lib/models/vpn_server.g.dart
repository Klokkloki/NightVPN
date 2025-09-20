// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vpn_server.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VpnServerAdapter extends TypeAdapter<VpnServer> {
  @override
  final int typeId = 0;

  @override
  VpnServer read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VpnServer(
      id: fields[0] as String,
      name: fields[1] as String,
      country: fields[2] as String,
      countryCode: fields[3] as String,
      city: fields[4] as String,
      host: fields[5] as String,
      port: fields[6] as int,
      protocol: fields[7] as String,
      ping: fields[8] as int,
      load: fields[9] as double,
      isPremium: fields[10] as bool,
      flagEmoji: fields[11] as String,
      latitude: fields[12] as double,
      longitude: fields[13] as double,
      isRecommended: fields[14] as bool,
      config: fields[15] as String,
    );
  }

  @override
  void write(BinaryWriter writer, VpnServer obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.country)
      ..writeByte(3)
      ..write(obj.countryCode)
      ..writeByte(4)
      ..write(obj.city)
      ..writeByte(5)
      ..write(obj.host)
      ..writeByte(6)
      ..write(obj.port)
      ..writeByte(7)
      ..write(obj.protocol)
      ..writeByte(8)
      ..write(obj.ping)
      ..writeByte(9)
      ..write(obj.load)
      ..writeByte(10)
      ..write(obj.isPremium)
      ..writeByte(11)
      ..write(obj.flagEmoji)
      ..writeByte(12)
      ..write(obj.latitude)
      ..writeByte(13)
      ..write(obj.longitude)
      ..writeByte(14)
      ..write(obj.isRecommended)
      ..writeByte(15)
      ..write(obj.config);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VpnServerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
