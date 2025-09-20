import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class VpnPlugin {
  static const MethodChannel _channel = MethodChannel('nightvpn/vpn');

  /// Start VPN connection
  static Future<bool> startVpn({
    required String serverAddress,
    required int serverPort,
    required String protocol,
    required String username,
    required String password,
  }) async {
    try {
      final result = await _channel.invokeMethod('startVpn', {
        'serverAddress': serverAddress,
        'serverPort': serverPort,
        'protocol': protocol,
        'username': username,
        'password': password,
      });
      return result as bool;
    } on PlatformException catch (e) {
      debugPrint('Failed to start VPN: ${e.message}');
      return false;
    }
  }

  /// Stop VPN connection
  static Future<bool> stopVpn() async {
    try {
      final result = await _channel.invokeMethod('stopVpn');
      return result as bool;
    } on PlatformException catch (e) {
      debugPrint('Failed to stop VPN: ${e.message}');
      return false;
    }
  }

  /// Get VPN connection status
  static Future<bool> getVpnStatus() async {
    try {
      final result = await _channel.invokeMethod('getVpnStatus');
      return result as bool;
    } on PlatformException catch (e) {
      debugPrint('Failed to get VPN status: ${e.message}');
      return false;
    }
  }

  /// Request VPN permission
  static Future<bool> requestVpnPermission() async {
    try {
      final result = await _channel.invokeMethod('requestVpnPermission');
      return result as bool;
    } on PlatformException catch (e) {
      debugPrint('Failed to request VPN permission: ${e.message}');
      return false;
    }
  }

  /// Check if VPN permission is granted
  static Future<bool> isVpnPermissionGranted() async {
    try {
      final result = await _channel.invokeMethod('requestVpnPermission');
      return result as bool;
    } on PlatformException catch (e) {
      debugPrint('Failed to check VPN permission: ${e.message}');
      return false;
    }
  }

  /// Open VPN settings to grant permission
  static Future<void> openVpnSettings() async {
    try {
      await _channel.invokeMethod('openVpnSettings');
    } on PlatformException catch (e) {
      debugPrint('Failed to open VPN settings: ${e.message}');
    }
  }
}
