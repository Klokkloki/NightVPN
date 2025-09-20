import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'l10n/app_localizations.dart';
import 'core/theme.dart';
import 'services/android_vpn_service.dart';
import 'services/real_server_service.dart';
import 'services/language_service.dart';
import 'services/settings_service.dart';
import 'screens/home_screen.dart';
import 'models/vpn_server.dart';
import 'models/vpn_connection.dart';
import 'models/user_settings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Register adapters
  Hive.registerAdapter(VpnServerAdapter());
  Hive.registerAdapter(VpnConnectionAdapter());
  Hive.registerAdapter(VpnConnectionStatusAdapter());
  Hive.registerAdapter(UserSettingsAdapter());
  
  // Initialize services
  final vpnService = AndroidVpnService();
  final serverService = RealServerService();
  final languageService = LanguageService();
  final settingsService = SettingsService();
  
  await vpnService.initialize();
  await serverService.initialize();
  await languageService.initialize();
  await settingsService.initialize();
  
  runApp(NightVPNApp(
    vpnService: vpnService,
    serverService: serverService,
    languageService: languageService,
    settingsService: settingsService,
  ));
}

class NightVPNApp extends StatelessWidget {
  final AndroidVpnService vpnService;
  final RealServerService serverService;
  final LanguageService languageService;
  final SettingsService settingsService;

  const NightVPNApp({
    super.key,
    required this.vpnService,
    required this.serverService,
    required this.languageService,
    required this.settingsService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: vpnService),
        ChangeNotifierProvider.value(value: serverService),
        ChangeNotifierProvider.value(value: languageService),
        ChangeNotifierProvider.value(value: settingsService),
      ],
      child: Consumer<LanguageService>(
        builder: (context, languageService, child) {
          return MaterialApp(
            title: 'NightVPN',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: ThemeMode.dark, // Default to dark theme
            
            // Localization
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: LanguageService.supportedLocales,
            locale: languageService.currentLocale,
            
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
