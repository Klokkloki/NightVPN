// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserSettingsAdapter extends TypeAdapter<UserSettings> {
  @override
  final int typeId = 3;

  @override
  UserSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserSettings(
      preferredProtocol: fields[0] as String,
      autoConnect: fields[1] as bool,
      killSwitch: fields[2] as bool,
      dnsLeakProtection: fields[3] as bool,
      customDns: fields[4] as String,
      notificationsEnabled: fields[5] as bool,
      darkMode: fields[6] as bool,
      language: fields[7] as String,
      splitTunneling: fields[8] as bool,
      excludedApps: (fields[9] as List).cast<String>(),
      startOnBoot: fields[10] as bool,
      reconnectOnNetworkChange: fields[11] as bool,
      connectionTimeout: fields[12] as int,
      showTrafficStats: fields[13] as bool,
      useObfuscation: fields[14] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, UserSettings obj) {
    writer
      ..writeByte(15)
      ..writeByte(0)
      ..write(obj.preferredProtocol)
      ..writeByte(1)
      ..write(obj.autoConnect)
      ..writeByte(2)
      ..write(obj.killSwitch)
      ..writeByte(3)
      ..write(obj.dnsLeakProtection)
      ..writeByte(4)
      ..write(obj.customDns)
      ..writeByte(5)
      ..write(obj.notificationsEnabled)
      ..writeByte(6)
      ..write(obj.darkMode)
      ..writeByte(7)
      ..write(obj.language)
      ..writeByte(8)
      ..write(obj.splitTunneling)
      ..writeByte(9)
      ..write(obj.excludedApps)
      ..writeByte(10)
      ..write(obj.startOnBoot)
      ..writeByte(11)
      ..write(obj.reconnectOnNetworkChange)
      ..writeByte(12)
      ..write(obj.connectionTimeout)
      ..writeByte(13)
      ..write(obj.showTrafficStats)
      ..writeByte(14)
      ..write(obj.useObfuscation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
