class WalkingSession {
  final String id;
  final String userId;
  final double distanceCovered; // in km
  final int pointsEarned;
  final DateTime startTime;
  final DateTime? endTime;
  final bool isActive;

  WalkingSession({
    required this.id,
    required this.userId,
    this.distanceCovered = 0.0,
    this.pointsEarned = 0,
    required this.startTime,
    this.endTime,
    this.isActive = true,
  });

  factory WalkingSession.fromMap(Map<String, dynamic> map, String id) {
    return WalkingSession(
      id: id,
      userId: map['userId'] ?? '',
      distanceCovered: (map['distanceCovered'] ?? 0).toDouble(),
      pointsEarned: map['pointsEarned'] ?? 0,
      startTime: DateTime.parse(map['startTime']),
      endTime: map['endTime'] != null ? DateTime.parse(map['endTime']) : null,
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'distanceCovered': distanceCovered,
      'pointsEarned': pointsEarned,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'isActive': isActive,
    };
  }

  WalkingSession copyWith({
    String? id,
    String? userId,
    double? distanceCovered,
    int? pointsEarned,
    DateTime? startTime,
    DateTime? endTime,
    bool? isActive,
  }) {
    return WalkingSession(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      distanceCovered: distanceCovered ?? this.distanceCovered,
      pointsEarned: pointsEarned ?? this.pointsEarned,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isActive: isActive ?? this.isActive,
    );
  }
}
