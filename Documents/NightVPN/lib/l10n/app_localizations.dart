import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'NightVPN'**
  String get appTitle;

  /// Status when VPN is connected
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// Status when VPN is disconnected
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get disconnected;

  /// Status when VPN is connecting
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get connecting;

  /// Title for server selection screen
  ///
  /// In en, this message translates to:
  /// **'Select Server'**
  String get selectServer;

  /// Title for available servers list
  ///
  /// In en, this message translates to:
  /// **'Available Servers'**
  String get availableServers;

  /// Button to view all servers
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// Settings screen title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Quick actions section title
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// Speed test button
  ///
  /// In en, this message translates to:
  /// **'Speed Test'**
  String get speedTest;

  /// DNS leak test button
  ///
  /// In en, this message translates to:
  /// **'Leak Test'**
  String get leakTest;

  /// Change server button
  ///
  /// In en, this message translates to:
  /// **'Change Server'**
  String get changeServer;

  /// Connection statistics title
  ///
  /// In en, this message translates to:
  /// **'Connection Stats'**
  String get connectionStats;

  /// Download data label
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// Upload data label
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// Connection duration label
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// VPN protocol label
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get protocol;

  /// IP address label
  ///
  /// In en, this message translates to:
  /// **'Your IP Address'**
  String get yourIpAddress;

  /// Connection settings section
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get connection;

  /// Security settings section
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// App settings section
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// Advanced settings section
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// About section
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// Preferred VPN protocol setting
  ///
  /// In en, this message translates to:
  /// **'Preferred Protocol'**
  String get preferredProtocol;

  /// Auto connect setting
  ///
  /// In en, this message translates to:
  /// **'Auto Connect'**
  String get autoConnect;

  /// Auto connect setting description
  ///
  /// In en, this message translates to:
  /// **'Automatically connect to VPN when app starts'**
  String get autoConnectDescription;

  /// Kill switch setting
  ///
  /// In en, this message translates to:
  /// **'Kill Switch'**
  String get killSwitch;

  /// Kill switch setting description
  ///
  /// In en, this message translates to:
  /// **'Block internet if VPN disconnects'**
  String get killSwitchDescription;

  /// DNS leak protection setting
  ///
  /// In en, this message translates to:
  /// **'DNS Leak Protection'**
  String get dnsLeakProtection;

  /// DNS leak protection description
  ///
  /// In en, this message translates to:
  /// **'Prevent DNS requests from leaking'**
  String get dnsLeakProtectionDescription;

  /// Use obfuscation setting
  ///
  /// In en, this message translates to:
  /// **'Use Obfuscation'**
  String get useObfuscation;

  /// Use obfuscation description
  ///
  /// In en, this message translates to:
  /// **'Hide VPN traffic (for bypassing DPI)'**
  String get useObfuscationDescription;

  /// Dark mode setting
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// Dark mode description
  ///
  /// In en, this message translates to:
  /// **'Use dark theme'**
  String get darkModeDescription;

  /// Notifications setting
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Notifications description
  ///
  /// In en, this message translates to:
  /// **'Show connection notifications'**
  String get notificationsDescription;

  /// Show traffic stats setting
  ///
  /// In en, this message translates to:
  /// **'Show Traffic Stats'**
  String get showTrafficStats;

  /// Show traffic stats description
  ///
  /// In en, this message translates to:
  /// **'Display connection statistics'**
  String get showTrafficStatsDescription;

  /// Start on boot setting
  ///
  /// In en, this message translates to:
  /// **'Start on Boot'**
  String get startOnBoot;

  /// Start on boot description
  ///
  /// In en, this message translates to:
  /// **'Launch app when device starts'**
  String get startOnBootDescription;

  /// Connection timeout setting
  ///
  /// In en, this message translates to:
  /// **'Connection Timeout'**
  String get connectionTimeout;

  /// Split tunneling setting
  ///
  /// In en, this message translates to:
  /// **'Split Tunneling'**
  String get splitTunneling;

  /// Split tunneling description
  ///
  /// In en, this message translates to:
  /// **'Exclude apps from VPN'**
  String get splitTunnelingDescription;

  /// App version label
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// Build number label
  ///
  /// In en, this message translates to:
  /// **'Build'**
  String get build;

  /// Last update label
  ///
  /// In en, this message translates to:
  /// **'Last Update'**
  String get lastUpdate;

  /// Privacy policy link
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Terms of service link
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// Contact support link
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get contactSupport;

  /// Recommended servers filter
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// Fastest servers filter
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get fastest;

  /// Premium servers filter
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// All servers filter
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Premium only toggle
  ///
  /// In en, this message translates to:
  /// **'Premium Only'**
  String get premiumOnly;

  /// No servers found message
  ///
  /// In en, this message translates to:
  /// **'No servers found'**
  String get noServersFound;

  /// Try adjusting filters message
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters'**
  String get tryAdjustingFilters;

  /// Speed test in progress message
  ///
  /// In en, this message translates to:
  /// **'Testing your connection speed...'**
  String get testingConnectionSpeed;

  /// Speed test description
  ///
  /// In en, this message translates to:
  /// **'Test your internet connection speed'**
  String get testYourConnectionSpeed;

  /// Start test button
  ///
  /// In en, this message translates to:
  /// **'Start Test'**
  String get startTest;

  /// Close button
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Test again button
  ///
  /// In en, this message translates to:
  /// **'Test Again'**
  String get testAgain;

  /// DNS leak test in progress
  ///
  /// In en, this message translates to:
  /// **'Checking for DNS leaks...'**
  String get checkingForDnsLeaks;

  /// DNS leaks detected message
  ///
  /// In en, this message translates to:
  /// **'DNS leaks detected!'**
  String get dnsLeaksDetected;

  /// No DNS leaks detected message
  ///
  /// In en, this message translates to:
  /// **'No DNS leaks detected!'**
  String get noDnsLeaksDetected;

  /// DNS leak warning
  ///
  /// In en, this message translates to:
  /// **'Your DNS requests may be visible to your ISP.'**
  String get dnsRequestsMayBeVisible;

  /// DNS protection confirmation
  ///
  /// In en, this message translates to:
  /// **'Your DNS requests are properly protected.'**
  String get dnsRequestsProtected;

  /// IP address copied message
  ///
  /// In en, this message translates to:
  /// **'IP address copied to clipboard'**
  String get ipAddressCopied;

  /// Select protocol dialog title
  ///
  /// In en, this message translates to:
  /// **'Select Protocol'**
  String get selectProtocol;

  /// Custom DNS setting
  ///
  /// In en, this message translates to:
  /// **'Custom DNS'**
  String get customDns;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Save button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Seconds unit
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
