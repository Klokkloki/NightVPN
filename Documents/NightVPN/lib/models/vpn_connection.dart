import 'package:hive/hive.dart';

part 'vpn_connection.g.dart';

@HiveType(typeId: 1)
enum VpnConnectionStatus {
  @HiveField(0)
  disconnected,
  @HiveField(1)
  connecting,
  @HiveField(2)
  connected,
  @HiveField(3)
  disconnecting,
  @HiveField(4)
  error,
}

@HiveType(typeId: 2)
class VpnConnection extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String serverId;

  @HiveField(2)
  final VpnConnectionStatus status;

  @HiveField(3)
  final DateTime? connectedAt;

  @HiveField(4)
  final DateTime? disconnectedAt;

  @HiveField(5)
  final int bytesReceived;

  @HiveField(6)
  final int bytesSent;

  @HiveField(7)
  final String? errorMessage;

  @HiveField(8)
  final String? clientIp;

  @HiveField(9)
  final String? serverIp;

  @HiveField(10)
  final String protocol;

  VpnConnection({
    required this.id,
    required this.serverId,
    required this.status,
    this.connectedAt,
    this.disconnectedAt,
    this.bytesReceived = 0,
    this.bytesSent = 0,
    this.errorMessage,
    this.clientIp,
    this.serverIp,
    required this.protocol,
  });

  VpnConnection copyWith({
    String? id,
    String? serverId,
    VpnConnectionStatus? status,
    DateTime? connectedAt,
    DateTime? disconnectedAt,
    int? bytesReceived,
    int? bytesSent,
    String? errorMessage,
    String? clientIp,
    String? serverIp,
    String? protocol,
  }) {
    return VpnConnection(
      id: id ?? this.id,
      serverId: serverId ?? this.serverId,
      status: status ?? this.status,
      connectedAt: connectedAt ?? this.connectedAt,
      disconnectedAt: disconnectedAt ?? this.disconnectedAt,
      bytesReceived: bytesReceived ?? this.bytesReceived,
      bytesSent: bytesSent ?? this.bytesSent,
      errorMessage: errorMessage ?? this.errorMessage,
      clientIp: clientIp ?? this.clientIp,
      serverIp: serverIp ?? this.serverIp,
      protocol: protocol ?? this.protocol,
    );
  }

  Duration? get connectionDuration {
    if (connectedAt == null) return null;
    final endTime = disconnectedAt ?? DateTime.now();
    return endTime.difference(connectedAt!);
  }

  String get formattedBytesReceived {
    return _formatBytes(bytesReceived);
  }

  String get formattedBytesSent {
    return _formatBytes(bytesSent);
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  @override
  String toString() {
    return 'VpnConnection(id: $id, serverId: $serverId, status: $status, connectedAt: $connectedAt)';
  }
}
