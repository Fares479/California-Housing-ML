import 'dart:convert';

enum PredictionLevel { low, medium, high }

enum AlertLevel { normal, alert, critical }

class PredictionModel {
  final String unitId;
  final double predictedProduction;
  final PredictionLevel level;
  final List<String> warnings;
  final List<String> recommendations;
  final AlertLevel alertLevel;
  final DateTime generatedAt;

  PredictionModel({
    required this.unitId,
    required this.predictedProduction,
    required this.level,
    required this.warnings,
    required this.recommendations,
    required this.alertLevel,
    required this.generatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'unitId': unitId,
      'predictedProduction': predictedProduction,
      'level': level.toString(),
      'warnings': warnings,
      'recommendations': recommendations,
      'alertLevel': alertLevel.toString(),
      'generatedAt': generatedAt.toIso8601String(),
    };
  }

  factory PredictionModel.fromMap(Map<String, dynamic> map) {
    return PredictionModel(
      unitId: map['unitId'] ?? '',
      predictedProduction: map['predictedProduction']?.toDouble() ?? 0.0,
      level: _parsePredictionLevel(map['level']),
      warnings: List<String>.from(map['warnings'] ?? []),
      recommendations: List<String>.from(map['recommendations'] ?? []),
      alertLevel: _parseAlertLevel(map['alertLevel']),
      generatedAt: map['generatedAt'] != null
          ? DateTime.parse(map['generatedAt'])
          : DateTime.now(),
    );
  }

  static PredictionLevel _parsePredictionLevel(String? level) {
    if (level == null) return PredictionLevel.medium;
    if (level.contains('low')) return PredictionLevel.low;
    if (level.contains('high')) return PredictionLevel.high;
    return PredictionLevel.medium;
  }

  static AlertLevel _parseAlertLevel(String? level) {
    if (level == null) return AlertLevel.normal;
    if (level.contains('critical')) return AlertLevel.critical;
    if (level.contains('alert')) return AlertLevel.alert;
    return AlertLevel.normal;
  }

  String toJson() => json.encode(toMap());

  factory PredictionModel.fromJson(String source) =>
      PredictionModel.fromMap(json.decode(source));
}
