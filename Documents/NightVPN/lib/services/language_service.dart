import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  static final LanguageService _instance = LanguageService._internal();
  factory LanguageService() => _instance;
  LanguageService._internal();

  Locale _currentLocale = const Locale('en', '');
  static const String _languageKey = 'selected_language';

  // Getters
  Locale get currentLocale => _currentLocale;
  String get currentLanguageCode => _currentLocale.languageCode;
  bool get isRussian => _currentLocale.languageCode == 'ru';
  bool get isEnglish => _currentLocale.languageCode == 'en';

  // Supported locales
  static const List<Locale> supportedLocales = [
    Locale('en', ''), // English
    Locale('ru', ''), // Russian
  ];

  /// Initialize language service
  Future<void> initialize() async {
    await _loadSavedLanguage();
  }

  /// Load saved language from preferences
  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString(_languageKey);
      
      if (savedLanguage != null) {
        _currentLocale = Locale(savedLanguage);
      }
      
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load saved language: $e');
    }
  }

  /// Change language
  Future<void> changeLanguage(Locale locale) async {
    if (!supportedLocales.contains(locale)) {
      debugPrint('Unsupported locale: $locale');
      return;
    }

    _currentLocale = locale;
    notifyListeners();

    // Save to preferences
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, locale.languageCode);
    } catch (e) {
      debugPrint('Failed to save language: $e');
    }
  }

  /// Change language by code
  Future<void> changeLanguageByCode(String languageCode) async {
    final locale = Locale(languageCode);
    await changeLanguage(locale);
  }

  /// Toggle between English and Russian
  Future<void> toggleLanguage() async {
    if (isEnglish) {
      await changeLanguageByCode('ru');
    } else {
      await changeLanguageByCode('en');
    }
  }

  /// Get language name in current language
  String getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return isRussian ? 'Английский' : 'English';
      case 'ru':
        return isRussian ? 'Русский' : 'Russian';
      default:
        return languageCode;
    }
  }

  /// Get all available languages with names
  List<Map<String, String>> getAvailableLanguages() {
    return supportedLocales.map((locale) {
      return {
        'code': locale.languageCode,
        'name': getLanguageName(locale.languageCode),
      };
    }).toList();
  }
}
