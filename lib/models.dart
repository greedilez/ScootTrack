enum PlaceKind { route, park, spot }

class RidePlace {
  const RidePlace({
    required this.id,
    required this.name,
    required this.area,
    required this.kind,
    required this.description,
    required this.distanceKm,
    required this.difficulty,
    required this.rating,
    required this.reviewCount,
    required this.features,
    required this.gradient,
  });

  final String id;
  final String name;
  final String area;
  final PlaceKind kind;
  final String description;
  final double distanceKm;
  final int difficulty;
  final double rating;
  final int reviewCount;
  final List<String> features;
  final List<int> gradient;
}

class Trick {
  const Trick({
    required this.id,
    required this.name,
    required this.category,
    required this.level,
    required this.description,
    required this.steps,
    required this.tips,
    required this.prerequisites,
    required this.minutes,
  });

  final String id;
  final String name;
  final String category;
  final int level;
  final String description;
  final List<String> steps;
  final List<String> tips;
  final List<String> prerequisites;
  final int minutes;
}

class RideSession {
  RideSession({
    required this.id,
    required this.startedAt,
    required this.durationSeconds,
    required this.distanceKm,
    required this.tricks,
    required this.goalType,
    required this.goalValue,
  });

  final String id;
  final DateTime startedAt;
  final int durationSeconds;
  final double distanceKm;
  final int tricks;
  final String goalType;
  final double goalValue;

  Map<String, dynamic> toJson() => {
    'id': id,
    'startedAt': startedAt.toIso8601String(),
    'durationSeconds': durationSeconds,
    'distanceKm': distanceKm,
    'tricks': tricks,
    'goalType': goalType,
    'goalValue': goalValue,
  };

  factory RideSession.fromJson(Map<String, dynamic> json) => RideSession(
    id: json['id'] as String,
    startedAt: DateTime.parse(json['startedAt'] as String),
    durationSeconds: json['durationSeconds'] as int,
    distanceKm: (json['distanceKm'] as num).toDouble(),
    tricks: json['tricks'] as int,
    goalType: json['goalType'] as String,
    goalValue: (json['goalValue'] as num).toDouble(),
  );
}

class GearItem {
  GearItem({
    required this.id,
    required this.name,
    required this.category,
    required this.installedAt,
    required this.serviceIntervalDays,
    required this.notes,
  });

  final String id;
  final String name;
  final String category;
  final DateTime installedAt;
  final int serviceIntervalDays;
  final String notes;

  double get health {
    final age = DateTime.now().difference(installedAt).inDays;
    return (1 - age / serviceIntervalDays).clamp(0, 1);
  }

  int get daysRemaining =>
      serviceIntervalDays - DateTime.now().difference(installedAt).inDays;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'installedAt': installedAt.toIso8601String(),
    'serviceIntervalDays': serviceIntervalDays,
    'notes': notes,
  };

  factory GearItem.fromJson(Map<String, dynamic> json) => GearItem(
    id: json['id'] as String,
    name: json['name'] as String,
    category: json['category'] as String,
    installedAt: DateTime.parse(json['installedAt'] as String),
    serviceIntervalDays: json['serviceIntervalDays'] as int,
    notes: json['notes'] as String? ?? '',
  );
}
