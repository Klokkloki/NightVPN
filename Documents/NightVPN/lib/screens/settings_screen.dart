import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../core/theme.dart';
import '../models/user_settings.dart';
import '../services/language_service.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late UserSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = UserSettings(); // In real app, load from storage
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final languageService = context.watch<LanguageService>();
    final settingsService = context.watch<SettingsService>();
    
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.settings,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Connection Settings
            _buildSection(
              'Connection',
              Icons.vpn_key,
              [
                _buildProtocolSetting(),
                _buildSwitchSetting(
                  'Auto Connect',
                  'Automatically connect to VPN when app starts',
                  _settings.autoConnect,
                  (value) => _updateSetting('autoConnect', value),
                ),
                _buildSwitchSetting(
                  'Kill Switch',
                  'Block internet if VPN disconnects',
                  _settings.killSwitch,
                  (value) => _updateSetting('killSwitch', value),
                ),
                _buildSwitchSetting(
                  'Reconnect on Network Change',
                  'Automatically reconnect when network changes',
                  _settings.reconnectOnNetworkChange,
                  (value) => _updateSetting('reconnectOnNetworkChange', value),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Security Settings
            _buildSection(
              'Security',
              Icons.security,
              [
                _buildSwitchSetting(
                  'DNS Leak Protection',
                  'Prevent DNS requests from leaking',
                  _settings.dnsLeakProtection,
                  (value) => _updateSetting('dnsLeakProtection', value),
                ),
                _buildSwitchSetting(
                  'Use Obfuscation',
                  'Hide VPN traffic (for bypassing DPI)',
                  _settings.useObfuscation,
                  (value) => _updateSetting('useObfuscation', value),
                ),
                _buildDnsSetting(),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // App Settings
            _buildSection(
              l10n.app,
              Icons.settings,
              [
                _buildLanguageSetting(languageService),
                _buildSwitchSetting(
                  l10n.darkMode,
                  l10n.darkModeDescription,
                  settingsService.settings.darkMode,
                  (value) => settingsService.updateSetting('darkMode', value),
                ),
                _buildSwitchSetting(
                  l10n.notifications,
                  l10n.notificationsDescription,
                  _settings.notificationsEnabled,
                  (value) => _updateSetting('notificationsEnabled', value),
                ),
                _buildSwitchSetting(
                  l10n.showTrafficStats,
                  l10n.showTrafficStatsDescription,
                  _settings.showTrafficStats,
                  (value) => _updateSetting('showTrafficStats', value),
                ),
                _buildSwitchSetting(
                  l10n.startOnBoot,
                  l10n.startOnBootDescription,
                  _settings.startOnBoot,
                  (value) => _updateSetting('startOnBoot', value),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Advanced Settings
            _buildSection(
              'Advanced',
              Icons.tune,
              [
                _buildTimeoutSetting(),
                _buildSplitTunnelingSetting(),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // About Section
            _buildSection(
              'About',
              Icons.info,
              [
                _buildInfoTile('Version', '1.0.0'),
                _buildInfoTile('Build', '1'),
                _buildInfoTile('Last Update', 'Today'),
                _buildActionTile(
                  'Privacy Policy',
                  Icons.privacy_tip,
                  () {
                    // Navigate to privacy policy
                  },
                ),
                _buildActionTile(
                  'Terms of Service',
                  Icons.description,
                  () {
                    // Navigate to terms
                  },
                ),
                _buildActionTile(
                  'Contact Support',
                  Icons.support_agent,
                  () {
                    // Open support
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: AppTheme.primaryColor,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.3, end: 0);
  }

  Widget _buildSwitchSetting(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 12,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppTheme.primaryColor,
      ),
    );
  }

  Widget _buildProtocolSetting() {
    return ListTile(
      title: const Text(
        'Preferred Protocol',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        _settings.preferredProtocol,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.white54,
        size: 16,
      ),
      onTap: () {
        _showProtocolDialog();
      },
    );
  }

  Widget _buildDnsSetting() {
    return ListTile(
      title: const Text(
        'Custom DNS',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        _settings.customDns,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.white54,
        size: 16,
      ),
      onTap: () {
        _showDnsDialog();
      },
    );
  }

  Widget _buildTimeoutSetting() {
    return ListTile(
      title: const Text(
        'Connection Timeout',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        '${_settings.connectionTimeout} seconds',
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.white54,
        size: 16,
      ),
      onTap: () {
        _showTimeoutDialog();
      },
    );
  }

  Widget _buildSplitTunnelingSetting() {
    return ListTile(
      title: const Text(
        'Split Tunneling',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: const Text(
        'Exclude apps from VPN',
        style: TextStyle(
          color: Colors.white70,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.white54,
        size: 16,
      ),
      onTap: () {
        // Navigate to split tunneling settings
      },
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Text(
        value,
        style: const TextStyle(
          color: Colors.white70,
        ),
      ),
    );
  }

  Widget _buildActionTile(
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppTheme.primaryColor,
        size: 20,
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.white54,
        size: 16,
      ),
      onTap: onTap,
    );
  }

  Widget _buildLanguageSetting(LanguageService languageService) {
    return ListTile(
      leading: const Icon(
        Icons.language,
        color: AppTheme.primaryColor,
        size: 20,
      ),
      title: Text(
        'Language',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        languageService.getLanguageName(languageService.currentLanguageCode),
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.white54,
        size: 16,
      ),
      onTap: () {
        _showLanguageDialog(languageService);
      },
    );
  }

  void _updateSetting(String key, dynamic value) {
    setState(() {
      switch (key) {
        case 'autoConnect':
          _settings = _settings.copyWith(autoConnect: value);
          break;
        case 'killSwitch':
          _settings = _settings.copyWith(killSwitch: value);
          break;
        case 'reconnectOnNetworkChange':
          _settings = _settings.copyWith(reconnectOnNetworkChange: value);
          break;
        case 'dnsLeakProtection':
          _settings = _settings.copyWith(dnsLeakProtection: value);
          break;
        case 'useObfuscation':
          _settings = _settings.copyWith(useObfuscation: value);
          break;
        case 'darkMode':
          _settings = _settings.copyWith(darkMode: value);
          break;
        case 'notificationsEnabled':
          _settings = _settings.copyWith(notificationsEnabled: value);
          break;
        case 'showTrafficStats':
          _settings = _settings.copyWith(showTrafficStats: value);
          break;
        case 'startOnBoot':
          _settings = _settings.copyWith(startOnBoot: value);
          break;
      }
    });
    
    // In real app, save to storage
  }

  void _showProtocolDialog() {
    final protocols = ['WireGuard', 'OpenVPN', 'IKEv2'];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: const Text(
          'Select Protocol',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: protocols.map((protocol) {
            return ListTile(
              title: Text(
                protocol,
                style: const TextStyle(color: Colors.white),
              ),
              trailing: _settings.preferredProtocol == protocol
                  ? const Icon(Icons.check, color: AppTheme.primaryColor)
                  : null,
              onTap: () {
                setState(() {
                  _settings = _settings.copyWith(preferredProtocol: protocol);
                });
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showDnsDialog() {
    final controller = TextEditingController(text: _settings.customDns);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: const Text(
          'Custom DNS',
          style: TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: '1.1.1.1,1.0.0.1',
            hintStyle: TextStyle(color: Colors.white54),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _settings = _settings.copyWith(customDns: controller.text);
              });
              Navigator.of(context).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showTimeoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: const Text(
          'Connection Timeout',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [15, 30, 45, 60].map((timeout) {
            return ListTile(
              title: Text(
                '$timeout seconds',
                style: const TextStyle(color: Colors.white),
              ),
              trailing: _settings.connectionTimeout == timeout
                  ? const Icon(Icons.check, color: AppTheme.primaryColor)
                  : null,
              onTap: () {
                setState(() {
                  _settings = _settings.copyWith(connectionTimeout: timeout);
                });
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showLanguageDialog(LanguageService languageService) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        title: const Text(
          'Language',
          style: TextStyle(color: Colors.white),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: languageService.getAvailableLanguages().map((language) {
            return ListTile(
              title: Text(
                language['name']!,
                style: const TextStyle(color: Colors.white),
              ),
              trailing: languageService.currentLanguageCode == language['code']
                  ? const Icon(Icons.check, color: AppTheme.primaryColor)
                  : null,
              onTap: () {
                languageService.changeLanguageByCode(language['code']!);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
