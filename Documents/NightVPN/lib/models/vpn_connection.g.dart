// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vpn_connection.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class VpnConnectionAdapter extends TypeAdapter<VpnConnection> {
  @override
  final int typeId = 2;

  @override
  VpnConnection read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return VpnConnection(
      id: fields[0] as String,
      serverId: fields[1] as String,
      status: fields[2] as VpnConnectionStatus,
      connectedAt: fields[3] as DateTime?,
      disconnectedAt: fields[4] as DateTime?,
      bytesReceived: fields[5] as int,
      bytesSent: fields[6] as int,
      errorMessage: fields[7] as String?,
      clientIp: fields[8] as String?,
      serverIp: fields[9] as String?,
      protocol: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, VpnConnection obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.serverId)
      ..writeByte(2)
      ..write(obj.status)
      ..writeByte(3)
      ..write(obj.connectedAt)
      ..writeByte(4)
      ..write(obj.disconnectedAt)
      ..writeByte(5)
      ..write(obj.bytesReceived)
      ..writeByte(6)
      ..write(obj.bytesSent)
      ..writeByte(7)
      ..write(obj.errorMessage)
      ..writeByte(8)
      ..write(obj.clientIp)
      ..writeByte(9)
      ..write(obj.serverIp)
      ..writeByte(10)
      ..write(obj.protocol);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VpnConnectionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class VpnConnectionStatusAdapter extends TypeAdapter<VpnConnectionStatus> {
  @override
  final int typeId = 1;

  @override
  VpnConnectionStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return VpnConnectionStatus.disconnected;
      case 1:
        return VpnConnectionStatus.connecting;
      case 2:
        return VpnConnectionStatus.connected;
      case 3:
        return VpnConnectionStatus.disconnecting;
      case 4:
        return VpnConnectionStatus.error;
      default:
        return VpnConnectionStatus.disconnected;
    }
  }

  @override
  void write(BinaryWriter writer, VpnConnectionStatus obj) {
    switch (obj) {
      case VpnConnectionStatus.disconnected:
        writer.writeByte(0);
        break;
      case VpnConnectionStatus.connecting:
        writer.writeByte(1);
        break;
      case VpnConnectionStatus.connected:
        writer.writeByte(2);
        break;
      case VpnConnectionStatus.disconnecting:
        writer.writeByte(3);
        break;
      case VpnConnectionStatus.error:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VpnConnectionStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
