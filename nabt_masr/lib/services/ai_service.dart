import 'dart:math';
import '../models/prediction_model.dart';
import '../models/unit_model.dart';

class AIService {
  final Random _random = Random();

  // Generate predictions for all units
  Future<List<PredictionModel>> generatePredictions(
      List<UnitModel> units) async {
    // Simulate AI processing delay
    await Future.delayed(const Duration(seconds: 2));

    return units.map((unit) => _generatePredictionForUnit(unit)).toList();
  }

  // Generate prediction for a single unit
  PredictionModel _generatePredictionForUnit(UnitModel unit) {
    // Generate realistic production prediction (80-120% of actual)
    final double baseProduction = unit.actualProduction ?? 100.0;
    final double variation = _random.nextDouble() * 40 - 20; // -20 to +20
    final double predictedProduction = baseProduction + variation;

    // Determine prediction level
    final PredictionLevel level = _determinePredictionLevel(predictedProduction);

    // Determine alert level
    final AlertLevel alertLevel = _determineAlertLevel(predictedProduction);

    // Generate warnings based on production level
    final List<String> warnings = _generateWarnings(predictedProduction, unit);

    // Generate recommendations
    final List<String> recommendations =
        _generateRecommendations(predictedProduction, unit);

    return PredictionModel(
      unitId: unit.id,
      predictedProduction: double.parse(predictedProduction.toStringAsFixed(1)),
      level: level,
      warnings: warnings,
      recommendations: recommendations,
      alertLevel: alertLevel,
      generatedAt: DateTime.now(),
    );
  }

  PredictionLevel _determinePredictionLevel(double production) {
    if (production < 85) return PredictionLevel.low;
    if (production > 105) return PredictionLevel.high;
    return PredictionLevel.medium;
  }

  AlertLevel _determineAlertLevel(double production) {
    if (production < 75) return AlertLevel.critical;
    if (production < 85 || production > 115) return AlertLevel.alert;
    return AlertLevel.normal;
  }

  List<String> _generateWarnings(double production, UnitModel unit) {
    final List<String> warnings = [];

    if (production < 75) {
      warnings.add('Critical: Production significantly below target');
      warnings.add('Immediate intervention required');
    } else if (production < 85) {
      warnings.add('Warning: Production below expected levels');
    }

    if (production > 115) {
      warnings.add('Alert: Unusually high production detected');
      warnings.add('Verify data accuracy');
    }

    // Random environmental warnings
    if (_random.nextDouble() > 0.7) {
      final environmentalWarnings = [
        'Weather conditions may affect production',
        'Soil moisture levels need monitoring',
        'Temperature fluctuations detected',
        'Pest activity reported in nearby areas',
      ];
      warnings.add(
          environmentalWarnings[_random.nextInt(environmentalWarnings.length)]);
    }

    if (warnings.isEmpty) {
      warnings.add('No critical warnings at this time');
    }

    return warnings;
  }

  List<String> _generateRecommendations(
      double production, UnitModel unit) {
    final List<String> recommendations = [];

    if (production < 85) {
      recommendations.add('Increase irrigation frequency');
      recommendations.add('Check nutrient levels in soil');
      recommendations.add('Inspect for pest or disease issues');
    } else if (production > 105) {
      recommendations.add('Maintain current practices');
      recommendations.add('Document successful methods');
      recommendations.add('Consider expanding to other units');
    } else {
      recommendations.add('Continue standard maintenance');
      recommendations.add('Monitor daily progress');
    }

    // Random additional recommendations
    final additionalRecommendations = [
      'Schedule equipment maintenance',
      'Update worker training on best practices',
      'Review water usage efficiency',
      'Consider crop rotation planning',
      'Optimize fertilizer application timing',
      'Enhance pest control measures',
    ];

    if (_random.nextDouble() > 0.5) {
      recommendations.add(additionalRecommendations[
          _random.nextInt(additionalRecommendations.length)]);
    }

    return recommendations;
  }

  // Generate mock historical data for charts
  List<Map<String, double>> generateHistoricalData(int days) {
    final List<Map<String, double>> data = [];
    final double baseProduction = 90 + _random.nextDouble() * 20;

    for (int i = days; i >= 0; i--) {
      final double variation = _random.nextDouble() * 20 - 10;
      final double predicted = baseProduction + variation;
      final double actual = predicted + (_random.nextDouble() * 10 - 5);

      data.add({
        'day': (days - i).toDouble(),
        'predicted': double.parse(predicted.toStringAsFixed(1)),
        'actual': double.parse(actual.toStringAsFixed(1)),
      });
    }

    return data;
  }
}
