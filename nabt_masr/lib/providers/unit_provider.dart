import 'package:flutter/foundation.dart';
import '../models/unit_model.dart';
import '../models/prediction_model.dart';
import '../services/local_storage_service.dart';
import '../services/ai_service.dart';

class UnitProvider with ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();
  final AIService _aiService = AIService();

  List<UnitModel> _units = [];
  List<PredictionModel> _predictions = [];
  bool _isLoading = false;
  bool _isGeneratingPredictions = false;

  List<UnitModel> get units => _units;
  List<PredictionModel> get predictions => _predictions;
  bool get isLoading => _isLoading;
  bool get isGeneratingPredictions => _isGeneratingPredictions;

  // Load all units
  Future<void> loadUnits() async {
    _isLoading = true;
    notifyListeners();

    _units = await _storageService.getAllUnits();

    _isLoading = false;
    notifyListeners();
  }

  // Get unit by code
  Future<UnitModel?> getUnitByCode(String code) async {
    return await _storageService.getUnitByCode(code);
  }

  // Update unit
  Future<void> updateUnit(UnitModel unit) async {
    _isLoading = true;
    notifyListeners();

    await _storageService.saveUnit(unit);
    await loadUnits();

    _isLoading = false;
    notifyListeners();
  }

  // Generate AI predictions for all units
  Future<void> generatePredictions() async {
    _isGeneratingPredictions = true;
    notifyListeners();

    _predictions = await _aiService.generatePredictions(_units);
    await _storageService.savePredictions(_predictions);

    _isGeneratingPredictions = false;
    notifyListeners();
  }

  // Load saved predictions
  Future<void> loadPredictions() async {
    _predictions = await _storageService.getAllPredictions();
    notifyListeners();
  }

  // Get prediction for specific unit
  PredictionModel? getPredictionForUnit(String unitId) {
    try {
      return _predictions.firstWhere((p) => p.unitId == unitId);
    } catch (e) {
      return null;
    }
  }

  // Refresh all data
  Future<void> refresh() async {
    await loadUnits();
    await loadPredictions();
  }
}
