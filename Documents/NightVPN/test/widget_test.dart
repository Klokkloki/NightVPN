// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:nightvpn/main.dart';
import 'package:nightvpn/services/android_vpn_service.dart';
import 'package:nightvpn/services/real_server_service.dart';
import 'package:nightvpn/services/language_service.dart';
import 'package:nightvpn/services/settings_service.dart';

void main() {
  testWidgets('NightVPN app smoke test', (WidgetTester tester) async {
    // Initialize Hive for testing
    await Hive.initFlutter();
    
    // Create services
    final vpnService = AndroidVpnService();
    final serverService = RealServerService();
    final languageService = LanguageService();
    final settingsService = SettingsService();
    
    // Initialize services
    await vpnService.initialize();
    await serverService.initialize();
    await languageService.initialize();
    await settingsService.initialize();

    // Build our app and trigger a frame.
    await tester.pumpWidget(NightVPNApp(
      vpnService: vpnService,
      serverService: serverService,
      languageService: languageService,
      settingsService: settingsService,
    ));

    // Verify that our app title is displayed.
    expect(find.text('NightVPN'), findsOneWidget);
  });
}
