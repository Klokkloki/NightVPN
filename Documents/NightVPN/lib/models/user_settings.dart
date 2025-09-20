import 'package:hive/hive.dart';

part 'user_settings.g.dart';

@HiveType(typeId: 3)
class UserSettings extends HiveObject {
  @HiveField(0)
  final String preferredProtocol; // OpenVPN, WireGuard, IKEv2

  @HiveField(1)
  final bool autoConnect;

  @HiveField(2)
  final bool killSwitch;

  @HiveField(3)
  final bool dnsLeakProtection;

  @HiveField(4)
  final String customDns; // Custom DNS servers

  @HiveField(5)
  final bool notificationsEnabled;

  @HiveField(6)
  final bool darkMode;

  @HiveField(7)
  final String language;

  @HiveField(8)
  final bool splitTunneling;

  @HiveField(9)
  final List<String> excludedApps; // Apps to exclude from VPN

  @HiveField(10)
  final bool startOnBoot;

  @HiveField(11)
  final bool reconnectOnNetworkChange;

  @HiveField(12)
  final int connectionTimeout; // in seconds

  @HiveField(13)
  final bool showTrafficStats;

  @HiveField(14)
  final bool useObfuscation; // For bypassing DPI

  @HiveField(15)
  final String? lastConnectedServerId;

  @HiveField(16)
  final String dnsServer; // Primary DNS server

  UserSettings({
    this.preferredProtocol = 'WireGuard',
    this.autoConnect = false,
    this.killSwitch = true,
    this.dnsLeakProtection = true,
    this.customDns = '1.1.1.1,1.0.0.1',
    this.notificationsEnabled = true,
    this.darkMode = false,
    this.language = 'en',
    this.splitTunneling = false,
    this.excludedApps = const [],
    this.startOnBoot = false,
    this.reconnectOnNetworkChange = true,
    this.connectionTimeout = 30,
    this.showTrafficStats = true,
    this.useObfuscation = false,
    this.lastConnectedServerId,
    this.dnsServer = '1.1.1.1',
  });

  UserSettings copyWith({
    String? preferredProtocol,
    bool? autoConnect,
    bool? killSwitch,
    bool? dnsLeakProtection,
    String? customDns,
    bool? notificationsEnabled,
    bool? darkMode,
    String? language,
    bool? splitTunneling,
    List<String>? excludedApps,
    bool? startOnBoot,
    bool? reconnectOnNetworkChange,
    int? connectionTimeout,
    bool? showTrafficStats,
    bool? useObfuscation,
    String? lastConnectedServerId,
    String? dnsServer,
  }) {
    return UserSettings(
      preferredProtocol: preferredProtocol ?? this.preferredProtocol,
      autoConnect: autoConnect ?? this.autoConnect,
      killSwitch: killSwitch ?? this.killSwitch,
      dnsLeakProtection: dnsLeakProtection ?? this.dnsLeakProtection,
      customDns: customDns ?? this.customDns,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkMode: darkMode ?? this.darkMode,
      language: language ?? this.language,
      splitTunneling: splitTunneling ?? this.splitTunneling,
      excludedApps: excludedApps ?? this.excludedApps,
      startOnBoot: startOnBoot ?? this.startOnBoot,
      reconnectOnNetworkChange: reconnectOnNetworkChange ?? this.reconnectOnNetworkChange,
      connectionTimeout: connectionTimeout ?? this.connectionTimeout,
      showTrafficStats: showTrafficStats ?? this.showTrafficStats,
      useObfuscation: useObfuscation ?? this.useObfuscation,
      lastConnectedServerId: lastConnectedServerId ?? this.lastConnectedServerId,
      dnsServer: dnsServer ?? this.dnsServer,
    );
  }

  @override
  String toString() {
    return 'UserSettings(preferredProtocol: $preferredProtocol, autoConnect: $autoConnect, killSwitch: $killSwitch)';
  }
}
