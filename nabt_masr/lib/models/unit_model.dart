import 'dart:convert';

class UnitModel {
  final String id;
  final String name;
  final String workerName;
  final String? imagePath;
  final String? notes;
  final DateTime lastUpdate;
  final double? actualProduction;

  UnitModel({
    required this.id,
    required this.name,
    required this.workerName,
    this.imagePath,
    this.notes,
    required this.lastUpdate,
    this.actualProduction,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'workerName': workerName,
      'imagePath': imagePath,
      'notes': notes,
      'lastUpdate': lastUpdate.toIso8601String(),
      'actualProduction': actualProduction,
    };
  }

  factory UnitModel.fromMap(Map<String, dynamic> map) {
    return UnitModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      workerName: map['workerName'] ?? '',
      imagePath: map['imagePath'],
      notes: map['notes'],
      lastUpdate: map['lastUpdate'] != null
          ? DateTime.parse(map['lastUpdate'])
          : DateTime.now(),
      actualProduction: map['actualProduction']?.toDouble(),
    );
  }

  String toJson() => json.encode(toMap());

  factory UnitModel.fromJson(String source) =>
      UnitModel.fromMap(json.decode(source));

  UnitModel copyWith({
    String? id,
    String? name,
    String? workerName,
    String? imagePath,
    String? notes,
    DateTime? lastUpdate,
    double? actualProduction,
  }) {
    return UnitModel(
      id: id ?? this.id,
      name: name ?? this.name,
      workerName: workerName ?? this.workerName,
      imagePath: imagePath ?? this.imagePath,
      notes: notes ?? this.notes,
      lastUpdate: lastUpdate ?? this.lastUpdate,
      actualProduction: actualProduction ?? this.actualProduction,
    );
  }
}
