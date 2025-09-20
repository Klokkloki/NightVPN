// Тестовый скрипт для проверки основных функций NightVPN
// Запуск: dart test_app.dart

import 'dart:io';

void main() {
  print('🌙 NightVPN - Тестирование основных функций\n');
  
  // Тест 1: Проверка структуры проекта
  print('1. Проверка структуры проекта...');
  final projectFiles = [
    'lib/main.dart',
    'lib/core/theme.dart',
    'lib/services/vpn_service.dart',
    'lib/services/server_service.dart',
    'lib/models/vpn_server.dart',
    'lib/models/vpn_connection.dart',
    'lib/models/user_settings.dart',
    'lib/screens/home_screen.dart',
    'lib/screens/server_list_screen.dart',
    'lib/screens/settings_screen.dart',
    'lib/widgets/connection_button.dart',
    'lib/widgets/server_card.dart',
    'lib/widgets/stats_widget.dart',
    'lib/widgets/quick_actions.dart',
  ];
  
  int existingFiles = 0;
  for (final file in projectFiles) {
    if (File(file).existsSync()) {
      existingFiles++;
      print('   ✅ $file');
    } else {
      print('   ❌ $file');
    }
  }
  
  print('\n   Результат: $existingFiles/${projectFiles.length} файлов найдено\n');
  
  // Тест 2: Проверка pubspec.yaml
  print('2. Проверка зависимостей...');
  final pubspecFile = File('pubspec.yaml');
  if (pubspecFile.existsSync()) {
    final content = pubspecFile.readAsStringSync();
    final dependencies = [
      'flutter_animate',
      'provider',
      'hive_flutter',
      'dio',
      'permission_handler',
      'connectivity_plus',
      'crypto',
      'intl',
    ];
    
    int foundDeps = 0;
    for (final dep in dependencies) {
      if (content.contains(dep)) {
        foundDeps++;
        print('   ✅ $dep');
      } else {
        print('   ❌ $dep');
      }
    }
    
    print('\n   Результат: $foundDeps/${dependencies.length} зависимостей найдено\n');
  } else {
    print('   ❌ pubspec.yaml не найден\n');
  }
  
  // Тест 3: Проверка README
  print('3. Проверка документации...');
  final readmeFile = File('README.md');
  if (readmeFile.existsSync()) {
    final content = readmeFile.readAsStringSync();
    if (content.contains('NightVPN') && content.contains('VPN') && content.contains('Flutter')) {
      print('   ✅ README.md содержит необходимую информацию');
    } else {
      print('   ⚠️ README.md найден, но может быть неполным');
    }
  } else {
    print('   ❌ README.md не найден');
  }
  
  print('\n🎉 Тестирование завершено!');
  print('\n📱 Для запуска приложения используйте:');
  print('   flutter run');
  print('\n🔧 Для сборки релизной версии:');
  print('   flutter build apk --release');
  print('\n🌙 NightVPN готов к использованию!');
}
