import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_settings.dart';

class SettingsService extends ChangeNotifier {
  static final SettingsService _instance = SettingsService._internal();
  factory SettingsService() => _instance;
  SettingsService._internal();

  UserSettings _settings = UserSettings();
  bool _isInitialized = false;

  // Getters
  UserSettings get settings => _settings;
  bool get isInitialized => _isInitialized;

  /// Initialize settings service
  Future<void> initialize() async {
    try {
      await _loadSettings();
      _isInitialized = true;
      notifyListeners();
      debugPrint('Settings service initialized');
    } catch (e) {
      debugPrint('Failed to initialize settings service: $e');
    }
  }

  /// Load settings from SharedPreferences
  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      _settings = UserSettings(
        autoConnect: prefs.getBool('autoConnect') ?? false,
        killSwitch: prefs.getBool('killSwitch') ?? false,
        preferredProtocol: prefs.getString('preferredProtocol') ?? 'WireGuard',
        lastConnectedServerId: prefs.getString('lastConnectedServerId'),
        useObfuscation: prefs.getBool('enableObfuscation') ?? false,
        dnsServer: prefs.getString('dnsServer') ?? '1.1.1.1',
        darkMode: prefs.getBool('darkMode') ?? true,
        notificationsEnabled: prefs.getBool('notificationsEnabled') ?? true,
        showTrafficStats: prefs.getBool('showTrafficStats') ?? true,
        startOnBoot: prefs.getBool('startOnBoot') ?? false,
        connectionTimeout: prefs.getInt('connectionTimeout') ?? 30,
        splitTunneling: prefs.getBool('splitTunneling') ?? false,
        dnsLeakProtection: prefs.getBool('dnsLeakProtection') ?? true,
      );
      
      debugPrint('Settings loaded: $_settings');
    } catch (e) {
      debugPrint('Failed to load settings: $e');
      _settings = UserSettings(); // Use defaults
    }
  }

  /// Save settings to SharedPreferences
  Future<void> _saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      await prefs.setBool('autoConnect', _settings.autoConnect);
      await prefs.setBool('killSwitch', _settings.killSwitch);
      await prefs.setString('preferredProtocol', _settings.preferredProtocol);
      await prefs.setString('lastConnectedServerId', _settings.lastConnectedServerId ?? '');
      await prefs.setBool('enableObfuscation', _settings.useObfuscation);
      await prefs.setString('dnsServer', _settings.dnsServer);
      await prefs.setBool('darkMode', _settings.darkMode);
      await prefs.setBool('notificationsEnabled', _settings.notificationsEnabled);
      await prefs.setBool('showTrafficStats', _settings.showTrafficStats);
      await prefs.setBool('startOnBoot', _settings.startOnBoot);
      await prefs.setInt('connectionTimeout', _settings.connectionTimeout);
      await prefs.setBool('splitTunneling', _settings.splitTunneling);
      await prefs.setBool('dnsLeakProtection', _settings.dnsLeakProtection);
      
      debugPrint('Settings saved successfully');
    } catch (e) {
      debugPrint('Failed to save settings: $e');
    }
  }

  /// Update a specific setting
  Future<void> updateSetting(String key, dynamic value) async {
    try {
      switch (key) {
        case 'autoConnect':
          _settings = _settings.copyWith(autoConnect: value as bool);
          break;
        case 'killSwitch':
          _settings = _settings.copyWith(killSwitch: value as bool);
          break;
        case 'preferredProtocol':
          _settings = _settings.copyWith(preferredProtocol: value as String);
          break;
        case 'lastConnectedServerId':
          _settings = _settings.copyWith(lastConnectedServerId: value as String?);
          break;
        case 'enableObfuscation':
          _settings = _settings.copyWith(useObfuscation: value as bool);
          break;
        case 'dnsServer':
          _settings = _settings.copyWith(dnsServer: value as String);
          break;
        case 'darkMode':
          _settings = _settings.copyWith(darkMode: value as bool);
          break;
        case 'notificationsEnabled':
          _settings = _settings.copyWith(notificationsEnabled: value as bool);
          break;
        case 'showTrafficStats':
          _settings = _settings.copyWith(showTrafficStats: value as bool);
          break;
        case 'startOnBoot':
          _settings = _settings.copyWith(startOnBoot: value as bool);
          break;
        case 'connectionTimeout':
          _settings = _settings.copyWith(connectionTimeout: value as int);
          break;
        case 'splitTunneling':
          _settings = _settings.copyWith(splitTunneling: value as bool);
          break;
        case 'dnsLeakProtection':
          _settings = _settings.copyWith(dnsLeakProtection: value as bool);
          break;
        default:
          debugPrint('Unknown setting key: $key');
          return;
      }
      
      await _saveSettings();
      notifyListeners();
      debugPrint('Setting $key updated to $value');
    } catch (e) {
      debugPrint('Failed to update setting $key: $e');
    }
  }

  /// Update multiple settings at once
  Future<void> updateSettings(Map<String, dynamic> updates) async {
    try {
      for (final entry in updates.entries) {
        await updateSetting(entry.key, entry.value);
      }
    } catch (e) {
      debugPrint('Failed to update multiple settings: $e');
    }
  }

  /// Reset all settings to defaults
  Future<void> resetToDefaults() async {
    try {
      _settings = UserSettings();
      await _saveSettings();
      notifyListeners();
      debugPrint('Settings reset to defaults');
    } catch (e) {
      debugPrint('Failed to reset settings: $e');
    }
  }

  /// Get a specific setting value
  T? getSetting<T>(String key) {
    switch (key) {
      case 'autoConnect':
        return _settings.autoConnect as T?;
      case 'killSwitch':
        return _settings.killSwitch as T?;
      case 'preferredProtocol':
        return _settings.preferredProtocol as T?;
      case 'lastConnectedServerId':
        return _settings.lastConnectedServerId as T?;
      case 'enableObfuscation':
        return _settings.useObfuscation as T?;
      case 'dnsServer':
        return _settings.dnsServer as T?;
      case 'darkMode':
        return _settings.darkMode as T?;
      case 'notificationsEnabled':
        return _settings.notificationsEnabled as T?;
      case 'showTrafficStats':
        return _settings.showTrafficStats as T?;
      case 'startOnBoot':
        return _settings.startOnBoot as T?;
      case 'connectionTimeout':
        return _settings.connectionTimeout as T?;
      case 'splitTunneling':
        return _settings.splitTunneling as T?;
      case 'dnsLeakProtection':
        return _settings.dnsLeakProtection as T?;
      default:
        debugPrint('Unknown setting key: $key');
        return null;
    }
  }

  /// Check if a setting is enabled
  bool isSettingEnabled(String key) {
    final value = getSetting<bool>(key);
    return value ?? false;
  }

  /// Export settings as JSON
  Map<String, dynamic> exportSettings() {
    return {
      'autoConnect': _settings.autoConnect,
      'killSwitch': _settings.killSwitch,
      'preferredProtocol': _settings.preferredProtocol,
      'lastConnectedServerId': _settings.lastConnectedServerId,
        'enableObfuscation': _settings.useObfuscation,
      'dnsServer': _settings.dnsServer,
      'darkMode': _settings.darkMode,
      'notificationsEnabled': _settings.notificationsEnabled,
      'showTrafficStats': _settings.showTrafficStats,
      'startOnBoot': _settings.startOnBoot,
      'connectionTimeout': _settings.connectionTimeout,
      'splitTunneling': _settings.splitTunneling,
      'dnsLeakProtection': _settings.dnsLeakProtection,
      'exportedAt': DateTime.now().toIso8601String(),
    };
  }

  /// Import settings from JSON
  Future<void> importSettings(Map<String, dynamic> settings) async {
    try {
      await updateSettings({
        'autoConnect': settings['autoConnect'] ?? false,
        'killSwitch': settings['killSwitch'] ?? false,
        'preferredProtocol': settings['preferredProtocol'] ?? 'WireGuard',
        'lastConnectedServerId': settings['lastConnectedServerId'],
        'enableObfuscation': settings['enableObfuscation'] ?? false,
        'dnsServer': settings['dnsServer'] ?? '1.1.1.1',
        'darkMode': settings['darkMode'] ?? true,
        'notificationsEnabled': settings['notificationsEnabled'] ?? true,
        'showTrafficStats': settings['showTrafficStats'] ?? true,
        'startOnBoot': settings['startOnBoot'] ?? false,
        'connectionTimeout': settings['connectionTimeout'] ?? 30,
        'splitTunneling': settings['splitTunneling'] ?? false,
        'dnsLeakProtection': settings['dnsLeakProtection'] ?? true,
      });
      
      debugPrint('Settings imported successfully');
    } catch (e) {
      debugPrint('Failed to import settings: $e');
    }
  }
}
