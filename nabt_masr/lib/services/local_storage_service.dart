import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/unit_model.dart';
import '../models/prediction_model.dart';

class LocalStorageService {
  static const String _currentUserKey = 'current_user';
  static const String _unitsKey = 'units';
  static const String _predictionsKey = 'predictions';
  static const String _languageKey = 'language';

  // User Management
  Future<void> saveCurrentUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_currentUserKey, user.toJson());
  }

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_currentUserKey);
    if (userJson != null) {
      return UserModel.fromJson(userJson);
    }
    return null;
  }

  Future<void> clearCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  // Unit Management
  Future<void> saveUnit(UnitModel unit) async {
    final prefs = await SharedPreferences.getInstance();
    final units = await getAllUnits();
    
    // Update existing unit or add new one
    final index = units.indexWhere((u) => u.id == unit.id);
    if (index != -1) {
      units[index] = unit;
    } else {
      units.add(unit);
    }
    
    final unitsJson = units.map((u) => u.toJson()).toList();
    await prefs.setString(_unitsKey, json.encode(unitsJson));
  }

  Future<List<UnitModel>> getAllUnits() async {
    final prefs = await SharedPreferences.getInstance();
    final unitsJson = prefs.getString(_unitsKey);
    
    if (unitsJson != null) {
      final List<dynamic> unitsList = json.decode(unitsJson);
      return unitsList.map((u) => UnitModel.fromJson(u)).toList();
    }
    
    // Return mock data if no units exist
    return _generateMockUnits();
  }

  Future<UnitModel?> getUnitByCode(String code) async {
    final units = await getAllUnits();
    try {
      return units.firstWhere((u) => u.id == code);
    } catch (e) {
      return null;
    }
  }

  // Prediction Management
  Future<void> savePredictions(List<PredictionModel> predictions) async {
    final prefs = await SharedPreferences.getInstance();
    final predictionsJson = predictions.map((p) => p.toJson()).toList();
    await prefs.setString(_predictionsKey, json.encode(predictionsJson));
  }

  Future<List<PredictionModel>> getAllPredictions() async {
    final prefs = await SharedPreferences.getInstance();
    final predictionsJson = prefs.getString(_predictionsKey);
    
    if (predictionsJson != null) {
      final List<dynamic> predictionsList = json.decode(predictionsJson);
      return predictionsList.map((p) => PredictionModel.fromJson(p)).toList();
    }
    
    return [];
  }

  // Language Management
  Future<void> saveLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  Future<String?> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_languageKey);
  }

  // Generate mock units for testing
  List<UnitModel> _generateMockUnits() {
    return [
      UnitModel(
        id: 'UNIT001',
        name: 'Unit 1 - North Farm',
        workerName: 'Ahmed Hassan',
        lastUpdate: DateTime.now().subtract(const Duration(hours: 2)),
        actualProduction: 95.5,
      ),
      UnitModel(
        id: 'UNIT002',
        name: 'Unit 2 - South Farm',
        workerName: 'Mohamed Ali',
        lastUpdate: DateTime.now().subtract(const Duration(hours: 5)),
        actualProduction: 88.2,
      ),
      UnitModel(
        id: 'UNIT003',
        name: 'Unit 3 - East Farm',
        workerName: 'Fatma Ibrahim',
        lastUpdate: DateTime.now().subtract(const Duration(hours: 1)),
        actualProduction: 102.3,
      ),
      UnitModel(
        id: 'UNIT004',
        name: 'Unit 4 - West Farm',
        workerName: 'Sara Ahmed',
        lastUpdate: DateTime.now().subtract(const Duration(hours: 3)),
        actualProduction: 78.9,
      ),
      UnitModel(
        id: 'UNIT005',
        name: 'Unit 5 - Central Farm',
        workerName: 'Khaled Mahmoud',
        lastUpdate: DateTime.now().subtract(const Duration(minutes: 30)),
        actualProduction: 110.5,
      ),
    ];
  }

  // Clear all data
  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
