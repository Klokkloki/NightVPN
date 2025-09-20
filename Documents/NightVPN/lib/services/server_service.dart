import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/vpn_server.dart';

class ServerService extends ChangeNotifier {
  static final ServerService _instance = ServerService._internal();
  factory ServerService() => _instance;
  ServerService._internal();

  final Dio _dio = Dio();
  List<VpnServer> _servers = [];
  VpnServer? _recommendedServer;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<VpnServer> get servers => _servers;
  VpnServer? get recommendedServer => _recommendedServer;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Initialize server service
  Future<void> initialize() async {
    _dio.options.baseUrl = 'https://api.nightvpn.com'; // Replace with your API
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
    
    // Load servers from cache first
    await _loadServersFromCache();
    
    // Then fetch fresh data
    await fetchServers();
  }

  /// Fetch servers from API
  Future<void> fetchServers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // In a real implementation, this would fetch from your API
      // For now, we'll use mock data
      final mockServers = _getMockServers();
      
      _servers = mockServers;
      _recommendedServer = _findRecommendedServer();
      
      // Cache the servers
      await _cacheServers();
      
    } catch (e) {
      _error = e.toString();
      debugPrint('Failed to fetch servers: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Get mock servers for development
  List<VpnServer> _getMockServers() {
    return [
      VpnServer(
        id: 'us-1',
        name: 'United States #1',
        country: 'United States',
        countryCode: 'US',
        city: 'New York',
        host: 'us1.nightvpn.com',
        port: 443,
        protocol: 'WireGuard',
        ping: 45,
        load: 23.5,
        isPremium: false,
        flagEmoji: '🇺🇸',
        latitude: 40.7128,
        longitude: -74.0060,
        isRecommended: true,
        config: 'mock_config_1',
      ),
      VpnServer(
        id: 'uk-1',
        name: 'United Kingdom #1',
        country: 'United Kingdom',
        countryCode: 'GB',
        city: 'London',
        host: 'uk1.nightvpn.com',
        port: 443,
        protocol: 'WireGuard',
        ping: 67,
        load: 45.2,
        isPremium: false,
        flagEmoji: '🇬🇧',
        latitude: 51.5074,
        longitude: -0.1278,
        isRecommended: false,
        config: 'mock_config_2',
      ),
      VpnServer(
        id: 'de-1',
        name: 'Germany #1',
        country: 'Germany',
        countryCode: 'DE',
        city: 'Frankfurt',
        host: 'de1.nightvpn.com',
        port: 443,
        protocol: 'OpenVPN',
        ping: 89,
        load: 67.8,
        isPremium: true,
        flagEmoji: '🇩🇪',
        latitude: 50.1109,
        longitude: 8.6821,
        isRecommended: false,
        config: 'mock_config_3',
      ),
      VpnServer(
        id: 'jp-1',
        name: 'Japan #1',
        country: 'Japan',
        countryCode: 'JP',
        city: 'Tokyo',
        host: 'jp1.nightvpn.com',
        port: 443,
        protocol: 'WireGuard',
        ping: 123,
        load: 34.1,
        isPremium: false,
        flagEmoji: '🇯🇵',
        latitude: 35.6762,
        longitude: 139.6503,
        isRecommended: false,
        config: 'mock_config_4',
      ),
      VpnServer(
        id: 'nl-1',
        name: 'Netherlands #1',
        country: 'Netherlands',
        countryCode: 'NL',
        city: 'Amsterdam',
        host: 'nl1.nightvpn.com',
        port: 443,
        protocol: 'IKEv2',
        ping: 78,
        load: 56.3,
        isPremium: false,
        flagEmoji: '🇳🇱',
        latitude: 52.3676,
        longitude: 4.9041,
        isRecommended: false,
        config: 'mock_config_5',
      ),
      VpnServer(
        id: 'sg-1',
        name: 'Singapore #1',
        country: 'Singapore',
        countryCode: 'SG',
        city: 'Singapore',
        host: 'sg1.nightvpn.com',
        port: 443,
        protocol: 'WireGuard',
        ping: 156,
        load: 78.9,
        isPremium: true,
        flagEmoji: '🇸🇬',
        latitude: 1.3521,
        longitude: 103.8198,
        isRecommended: false,
        config: 'mock_config_6',
      ),
    ];
  }

  /// Find recommended server (lowest ping, lowest load)
  VpnServer? _findRecommendedServer() {
    if (_servers.isEmpty) return null;
    
    // Sort by ping and load
    final sortedServers = List<VpnServer>.from(_servers);
    sortedServers.sort((a, b) {
      final aScore = a.ping + (a.load * 2); // Weight load more than ping
      final bScore = b.ping + (b.load * 2);
      return aScore.compareTo(bScore);
    });
    
    return sortedServers.first;
  }

  /// Get servers by country
  List<VpnServer> getServersByCountry(String countryCode) {
    return _servers.where((server) => server.countryCode == countryCode).toList();
  }

  /// Get fastest server
  VpnServer? getFastestServer() {
    if (_servers.isEmpty) return null;
    
    final sortedServers = List<VpnServer>.from(_servers);
    sortedServers.sort((a, b) => a.ping.compareTo(b.ping));
    
    return sortedServers.first;
  }

  /// Get servers by protocol
  List<VpnServer> getServersByProtocol(String protocol) {
    return _servers.where((server) => server.protocol == protocol).toList();
  }

  /// Test server ping
  Future<int> testServerPing(VpnServer server) async {
    try {
      final stopwatch = Stopwatch()..start();
      
      // In real implementation, this would ping the server
      // For now, we'll simulate with the server's ping value
      await Future.delayed(Duration(milliseconds: server.ping));
      
      stopwatch.stop();
      return stopwatch.elapsedMilliseconds;
    } catch (e) {
      debugPrint('Ping test failed for ${server.name}: $e');
      return 9999; // High ping indicates failure
    }
  }

  /// Test all servers and update ping values
  Future<void> updateServerPings() async {
    for (final server in _servers) {
      final ping = await testServerPing(server);
      final index = _servers.indexWhere((s) => s.id == server.id);
      if (index != -1) {
        _servers[index] = _servers[index].copyWith(ping: ping);
      }
    }
    notifyListeners();
  }

  /// Cache servers to local storage
  Future<void> _cacheServers() async {
    try {
      // In real implementation, this would save to Hive or SharedPreferences
      // For now, we'll just simulate
      debugPrint('Caching ${_servers.length} servers');
    } catch (e) {
      debugPrint('Failed to cache servers: $e');
    }
  }

  /// Load servers from cache
  Future<void> _loadServersFromCache() async {
    try {
      // In real implementation, this would load from Hive or SharedPreferences
      // For now, we'll just simulate
      debugPrint('Loading servers from cache');
    } catch (e) {
      debugPrint('Failed to load servers from cache: $e');
    }
  }

  /// Get server configuration
  Future<String> getServerConfig(VpnServer server) async {
    try {
      // In real implementation, this would fetch from API
      // For now, return mock config
      return _generateMockConfig(server);
    } catch (e) {
      debugPrint('Failed to get server config: $e');
      rethrow;
    }
  }

  /// Generate mock server configuration
  String _generateMockConfig(VpnServer server) {
    switch (server.protocol) {
      case 'WireGuard':
        return '''
[Interface]
PrivateKey = mock_private_key
Address = 10.0.0.2/24
DNS = 1.1.1.1, 1.0.0.1

[Peer]
PublicKey = mock_public_key
Endpoint = ${server.host}:${server.port}
AllowedIPs = 0.0.0.0/0
PersistentKeepalive = 25
''';
      case 'OpenVPN':
        return '''
client
dev tun
proto udp
remote ${server.host} ${server.port}
resolv-retry infinite
nobind
persist-key
persist-tun
cipher AES-256-GCM
auth SHA256
verb 3
''';
      case 'IKEv2':
        return '''
# IKEv2 Configuration
Server: ${server.host}
Port: ${server.port}
Protocol: IKEv2
Authentication: Certificate
''';
      default:
        return 'Unknown protocol configuration';
    }
  }

  @override
  void dispose() {
    _dio.close();
    super.dispose();
  }
}
