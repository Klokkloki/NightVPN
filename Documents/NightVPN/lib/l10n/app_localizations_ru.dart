// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'NightVPN';

  @override
  String get connected => 'Подключено';

  @override
  String get disconnected => 'Отключено';

  @override
  String get connecting => 'Подключение...';

  @override
  String get selectServer => 'Выбор сервера';

  @override
  String get availableServers => 'Доступные серверы';

  @override
  String get viewAll => 'Показать все';

  @override
  String get settings => 'Настройки';

  @override
  String get quickActions => 'Быстрые действия';

  @override
  String get speedTest => 'Тест скорости';

  @override
  String get leakTest => 'Проверка утечек';

  @override
  String get changeServer => 'Сменить сервер';

  @override
  String get connectionStats => 'Статистика подключения';

  @override
  String get download => 'Загрузка';

  @override
  String get upload => 'Отправка';

  @override
  String get duration => 'Длительность';

  @override
  String get protocol => 'Протокол';

  @override
  String get yourIpAddress => 'Ваш IP адрес';

  @override
  String get connection => 'Подключение';

  @override
  String get security => 'Безопасность';

  @override
  String get app => 'Приложение';

  @override
  String get advanced => 'Дополнительно';

  @override
  String get about => 'О программе';

  @override
  String get preferredProtocol => 'Предпочитаемый протокол';

  @override
  String get autoConnect => 'Автоподключение';

  @override
  String get autoConnectDescription =>
      'Автоматически подключаться к VPN при запуске приложения';

  @override
  String get killSwitch => 'Аварийное отключение';

  @override
  String get killSwitchDescription => 'Блокировать интернет при отключении VPN';

  @override
  String get dnsLeakProtection => 'Защита от утечек DNS';

  @override
  String get dnsLeakProtectionDescription =>
      'Предотвращать утечки DNS запросов';

  @override
  String get useObfuscation => 'Использовать обфускацию';

  @override
  String get useObfuscationDescription =>
      'Скрывать VPN трафик (для обхода DPI)';

  @override
  String get darkMode => 'Темная тема';

  @override
  String get darkModeDescription => 'Использовать темную тему';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notificationsDescription => 'Показывать уведомления о подключении';

  @override
  String get showTrafficStats => 'Показывать статистику трафика';

  @override
  String get showTrafficStatsDescription => 'Отображать статистику подключения';

  @override
  String get startOnBoot => 'Запуск при загрузке';

  @override
  String get startOnBootDescription =>
      'Запускать приложение при включении устройства';

  @override
  String get connectionTimeout => 'Таймаут подключения';

  @override
  String get splitTunneling => 'Раздельное туннелирование';

  @override
  String get splitTunnelingDescription => 'Исключить приложения из VPN';

  @override
  String get version => 'Версия';

  @override
  String get build => 'Сборка';

  @override
  String get lastUpdate => 'Последнее обновление';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get termsOfService => 'Условия использования';

  @override
  String get contactSupport => 'Связаться с поддержкой';

  @override
  String get recommended => 'Рекомендуемые';

  @override
  String get fastest => 'Быстрые';

  @override
  String get premium => 'Премиум';

  @override
  String get all => 'Все';

  @override
  String get premiumOnly => 'Только премиум';

  @override
  String get noServersFound => 'Серверы не найдены';

  @override
  String get tryAdjustingFilters => 'Попробуйте изменить фильтры';

  @override
  String get testingConnectionSpeed => 'Тестирование скорости соединения...';

  @override
  String get testYourConnectionSpeed =>
      'Протестируйте скорость вашего интернет-соединения';

  @override
  String get startTest => 'Начать тест';

  @override
  String get close => 'Закрыть';

  @override
  String get testAgain => 'Тест снова';

  @override
  String get checkingForDnsLeaks => 'Проверка на утечки DNS...';

  @override
  String get dnsLeaksDetected => 'Обнаружены утечки DNS!';

  @override
  String get noDnsLeaksDetected => 'Утечки DNS не обнаружены!';

  @override
  String get dnsRequestsMayBeVisible =>
      'Ваши DNS запросы могут быть видны вашему провайдеру.';

  @override
  String get dnsRequestsProtected => 'Ваши DNS запросы надежно защищены.';

  @override
  String get ipAddressCopied => 'IP адрес скопирован в буфер обмена';

  @override
  String get selectProtocol => 'Выберите протокол';

  @override
  String get customDns => 'Пользовательский DNS';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get seconds => 'секунд';
}
