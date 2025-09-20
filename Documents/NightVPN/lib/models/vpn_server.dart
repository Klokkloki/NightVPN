import 'package:hive/hive.dart';

part 'vpn_server.g.dart';

@HiveType(typeId: 0)
class VpnServer extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String country;

  @HiveField(3)
  final String countryCode;

  @HiveField(4)
  final String city;

  @HiveField(5)
  final String host;

  @HiveField(6)
  final int port;

  @HiveField(7)
  final String protocol; // OpenVPN, WireGuard, IKEv2

  @HiveField(8)
  final int ping;

  @HiveField(9)
  final double load; // Server load percentage

  @HiveField(10)
  final bool isPremium;

  @HiveField(11)
  final String flagEmoji;

  @HiveField(12)
  final double latitude;

  @HiveField(13)
  final double longitude;

  @HiveField(14)
  final bool isRecommended;

  @HiveField(15)
  final String config; // VPN configuration

  VpnServer({
    required this.id,
    required this.name,
    required this.country,
    required this.countryCode,
    required this.city,
    required this.host,
    required this.port,
    required this.protocol,
    required this.ping,
    required this.load,
    required this.isPremium,
    required this.flagEmoji,
    required this.latitude,
    required this.longitude,
    required this.isRecommended,
    required this.config,
  });

  VpnServer copyWith({
    String? id,
    String? name,
    String? country,
    String? countryCode,
    String? city,
    String? host,
    int? port,
    String? protocol,
    int? ping,
    double? load,
    bool? isPremium,
    String? flagEmoji,
    double? latitude,
    double? longitude,
    bool? isRecommended,
    String? config,
  }) {
    return VpnServer(
      id: id ?? this.id,
      name: name ?? this.name,
      country: country ?? this.country,
      countryCode: countryCode ?? this.countryCode,
      city: city ?? this.city,
      host: host ?? this.host,
      port: port ?? this.port,
      protocol: protocol ?? this.protocol,
      ping: ping ?? this.ping,
      load: load ?? this.load,
      isPremium: isPremium ?? this.isPremium,
      flagEmoji: flagEmoji ?? this.flagEmoji,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isRecommended: isRecommended ?? this.isRecommended,
      config: config ?? this.config,
    );
  }

  @override
  String toString() {
    return 'VpnServer(id: $id, name: $name, country: $country, city: $city, ping: $ping)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is VpnServer && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
