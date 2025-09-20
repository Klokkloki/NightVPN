// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NightVPN';

  @override
  String get connected => 'Connected';

  @override
  String get disconnected => 'Disconnected';

  @override
  String get connecting => 'Connecting...';

  @override
  String get selectServer => 'Select Server';

  @override
  String get availableServers => 'Available Servers';

  @override
  String get viewAll => 'View All';

  @override
  String get settings => 'Settings';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get speedTest => 'Speed Test';

  @override
  String get leakTest => 'Leak Test';

  @override
  String get changeServer => 'Change Server';

  @override
  String get connectionStats => 'Connection Stats';

  @override
  String get download => 'Download';

  @override
  String get upload => 'Upload';

  @override
  String get duration => 'Duration';

  @override
  String get protocol => 'Protocol';

  @override
  String get yourIpAddress => 'Your IP Address';

  @override
  String get connection => 'Connection';

  @override
  String get security => 'Security';

  @override
  String get app => 'App';

  @override
  String get advanced => 'Advanced';

  @override
  String get about => 'About';

  @override
  String get preferredProtocol => 'Preferred Protocol';

  @override
  String get autoConnect => 'Auto Connect';

  @override
  String get autoConnectDescription =>
      'Automatically connect to VPN when app starts';

  @override
  String get killSwitch => 'Kill Switch';

  @override
  String get killSwitchDescription => 'Block internet if VPN disconnects';

  @override
  String get dnsLeakProtection => 'DNS Leak Protection';

  @override
  String get dnsLeakProtectionDescription =>
      'Prevent DNS requests from leaking';

  @override
  String get useObfuscation => 'Use Obfuscation';

  @override
  String get useObfuscationDescription =>
      'Hide VPN traffic (for bypassing DPI)';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkModeDescription => 'Use dark theme';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsDescription => 'Show connection notifications';

  @override
  String get showTrafficStats => 'Show Traffic Stats';

  @override
  String get showTrafficStatsDescription => 'Display connection statistics';

  @override
  String get startOnBoot => 'Start on Boot';

  @override
  String get startOnBootDescription => 'Launch app when device starts';

  @override
  String get connectionTimeout => 'Connection Timeout';

  @override
  String get splitTunneling => 'Split Tunneling';

  @override
  String get splitTunnelingDescription => 'Exclude apps from VPN';

  @override
  String get version => 'Version';

  @override
  String get build => 'Build';

  @override
  String get lastUpdate => 'Last Update';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get contactSupport => 'Contact Support';

  @override
  String get recommended => 'Recommended';

  @override
  String get fastest => 'Fastest';

  @override
  String get premium => 'Premium';

  @override
  String get all => 'All';

  @override
  String get premiumOnly => 'Premium Only';

  @override
  String get noServersFound => 'No servers found';

  @override
  String get tryAdjustingFilters => 'Try adjusting your filters';

  @override
  String get testingConnectionSpeed => 'Testing your connection speed...';

  @override
  String get testYourConnectionSpeed => 'Test your internet connection speed';

  @override
  String get startTest => 'Start Test';

  @override
  String get close => 'Close';

  @override
  String get testAgain => 'Test Again';

  @override
  String get checkingForDnsLeaks => 'Checking for DNS leaks...';

  @override
  String get dnsLeaksDetected => 'DNS leaks detected!';

  @override
  String get noDnsLeaksDetected => 'No DNS leaks detected!';

  @override
  String get dnsRequestsMayBeVisible =>
      'Your DNS requests may be visible to your ISP.';

  @override
  String get dnsRequestsProtected =>
      'Your DNS requests are properly protected.';

  @override
  String get ipAddressCopied => 'IP address copied to clipboard';

  @override
  String get selectProtocol => 'Select Protocol';

  @override
  String get customDns => 'Custom DNS';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get seconds => 'seconds';
}
