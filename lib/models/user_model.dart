class UserModel {
  final String id;
  final String username;
  final String email;
  final int points;
  final double totalDistance; // in km
  final int level;
  final DateTime createdAt;

  // Fitness Data
  final double? height; // in cm
  final double? weight; // in kg
  final int? age;
  final String? gender; // 'male', 'female', 'other'
  final double? targetWeight; // in kg
  final int? dailyStepGoal;
  final double? dailyDistanceGoal; // in km

  // Shield/Protection System
  final DateTime? shieldExpiresAt; // When the 1-hour shield expires
  final int totalWalkingSessions;

  // Streak System
  final int currentStreak; // Current consecutive days
  final int longestStreak; // Longest streak achieved
  final DateTime? lastActiveDate; // Last day user was active

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    this.points = 0,
    this.totalDistance = 0.0,
    this.level = 1,
    required this.createdAt,
    // Fitness Data
    this.height,
    this.weight,
    this.age,
    this.gender,
    this.targetWeight,
    this.dailyStepGoal = 10000,
    this.dailyDistanceGoal = 5.0,
    // Shield
    this.shieldExpiresAt,
    this.totalWalkingSessions = 0,
    // Streak
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastActiveDate,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      username: map['username'] ?? '',
      email: map['email'] ?? '',
      points: map['points'] ?? 0,
      totalDistance: (map['totalDistance'] ?? 0).toDouble(),
      level: map['level'] ?? 1,
      createdAt: DateTime.parse(map['createdAt']),
      // Fitness
      height: map['height'] != null ? (map['height'] as num).toDouble() : null,
      weight: map['weight'] != null ? (map['weight'] as num).toDouble() : null,
      age: map['age'],
      gender: map['gender'],
      targetWeight: map['targetWeight'] != null
          ? (map['targetWeight'] as num).toDouble()
          : null,
      dailyStepGoal: map['dailyStepGoal'] ?? 10000,
      dailyDistanceGoal: map['dailyDistanceGoal'] != null
          ? (map['dailyDistanceGoal'] as num).toDouble()
          : 5.0,
      // Shield
      shieldExpiresAt: map['shieldExpiresAt'] != null
          ? DateTime.parse(map['shieldExpiresAt'])
          : null,
      totalWalkingSessions: map['totalWalkingSessions'] ?? 0,
      // Streak
      currentStreak: map['currentStreak'] ?? 0,
      longestStreak: map['longestStreak'] ?? 0,
      lastActiveDate: map['lastActiveDate'] != null
          ? DateTime.parse(map['lastActiveDate'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'username': username,
      'email': email,
      'points': points,
      'totalDistance': totalDistance,
      'level': level,
      'createdAt': createdAt.toIso8601String(),
      // Fitness
      'height': height,
      'weight': weight,
      'age': age,
      'gender': gender,
      'targetWeight': targetWeight,
      'dailyStepGoal': dailyStepGoal,
      'dailyDistanceGoal': dailyDistanceGoal,
      // Shield
      'shieldExpiresAt': shieldExpiresAt?.toIso8601String(),
      'totalWalkingSessions': totalWalkingSessions,
      // Streak
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'lastActiveDate': lastActiveDate?.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? username,
    String? email,
    int? points,
    double? totalDistance,
    int? level,
    DateTime? createdAt,
    double? height,
    double? weight,
    int? age,
    String? gender,
    double? targetWeight,
    int? dailyStepGoal,
    double? dailyDistanceGoal,
    DateTime? shieldExpiresAt,
    int? totalWalkingSessions,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActiveDate,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      points: points ?? this.points,
      totalDistance: totalDistance ?? this.totalDistance,
      level: level ?? this.level,
      createdAt: createdAt ?? this.createdAt,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      targetWeight: targetWeight ?? this.targetWeight,
      dailyStepGoal: dailyStepGoal ?? this.dailyStepGoal,
      dailyDistanceGoal: dailyDistanceGoal ?? this.dailyDistanceGoal,
      shieldExpiresAt: shieldExpiresAt ?? this.shieldExpiresAt,
      totalWalkingSessions: totalWalkingSessions ?? this.totalWalkingSessions,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
    );
  }

  // Calculate BMI
  double? get bmi {
    if (height == null || weight == null || height == 0) return null;
    final heightInMeters = height! / 100;
    return weight! / (heightInMeters * heightInMeters);
  }

  // Get BMI category
  String? get bmiCategory {
    final bmiValue = bmi;
    if (bmiValue == null) return null;

    if (bmiValue < 18.5) return 'Underweight';
    if (bmiValue < 25) return 'Normal';
    if (bmiValue < 30) return 'Overweight';
    return 'Obese';
  }

  // Check if shield is active
  bool get hasActiveShield {
    if (shieldExpiresAt == null) return false;
    return DateTime.now().isBefore(shieldExpiresAt!);
  }

  // Get remaining shield time in minutes
  int? get shieldRemainingMinutes {
    if (!hasActiveShield) return null;
    return shieldExpiresAt!.difference(DateTime.now()).inMinutes;
  }
}
