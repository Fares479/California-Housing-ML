import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';

class LocaleProvider with ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  // Initialize locale from storage
  Future<void> initialize() async {
    final savedLanguage = await _storageService.getLanguage();
    if (savedLanguage != null) {
      _locale = Locale(savedLanguage);
      notifyListeners();
    }
  }

  // Set locale
  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;

    _locale = locale;
    await _storageService.saveLanguage(locale.languageCode);
    notifyListeners();
  }

  // Clear locale (reset to default)
  Future<void> clearLocale() async {
    _locale = const Locale('en');
    await _storageService.saveLanguage('en');
    notifyListeners();
  }
}
